module Domain where

import Model
import Data.Char (isDigit)
import Data.List (find)

animalExiste :: Int -> ListaDeAnimais -> Bool
animalExiste _ [] = False
animalExiste procurado (Animal i _ _ _ _ _ _ : xs)
    | procurado == i = True
    | otherwise      = animalExiste procurado xs

clienteExiste :: Int -> ListaDeAdotantes -> Bool
clienteExiste _ [] = False
clienteExiste procurado (Adotante i _ _ _ : xs)
    | procurado == i = True
    | otherwise      = clienteExiste procurado xs

estaAdotado :: Int -> ListaDeAnimais -> Bool
estaAdotado _ [] = False
estaAdotado procurado (Animal i _ _ _ _ _ est : xs)
    | procurado == i = est
    | otherwise      = estaAdotado procurado xs

-- Verificar disponibilidade de um animal

estaDisponivel :: Int -> ListaDeAnimais -> Bool
estaDisponivel procurado animais =
    animalExiste procurado animais &&
    not (estaAdotado procurado animais)

marcarComoAdotado :: Int -> ListaDeAnimais -> ListaDeAnimais
marcarComoAdotado procurado = map atualizar
  where
    atualizar a
        | idAnimal a == procurado = a { adotado = True }
        | otherwise               = a

marcarComoDisponivel :: Int -> ListaDeAnimais -> ListaDeAnimais
marcarComoDisponivel procurado = map atualizar
  where
    atualizar a
        | idAnimal a == procurado = a { adotado = False }
        | otherwise               = a

obterAnimaisDisponiveis :: ListaDeAnimais -> ListaDeAnimais
obterAnimaisDisponiveis = filter (not . adotado)

obterAnimaisAdotados :: ListaDeAnimais -> ListaDeAnimais
obterAnimaisAdotados [] = []
obterAnimaisAdotados (a:xs)
    | adotado a = a : obterAnimaisAdotados xs
    | otherwise = obterAnimaisAdotados xs

adicionarAdocoes :: Int -> Int -> ListaDeAdotantes -> ListaDeAdotantes
adicionarAdocoes procurado qtd
    | qtd <= 0  = id
    | otherwise = map atualizar
  where
    atualizar ad
        | idAdotante ad == procurado =
            ad { numeroAdocoes = numeroAdocoes ad + qtd }
        | otherwise = ad

-- Gestão de adotantes

validarAdotanteE :: Adotante -> Either ErroDominio Adotante
validarAdotanteE ad = do
    exigirE (idAdotante ad > 0) IdInvalido
    exigirE (not (null (nomeAdotante ad))) NomeVazio
    exigirE (length (telefone ad) == 9 &&
             all isDigit (telefone ad)) TelefoneInvalido
    exigirE (numeroAdocoes ad >= 0) NumeroAdocoesInvalido
    return ad

validarAdotante :: Adotante -> Maybe Adotante
validarAdotante ad =
    case validarAdotanteE ad of
        Left _       -> Nothing
        Right valido -> Just valido

adicionarAdotante :: Adotante -> ListaDeAdotantes -> Maybe ListaDeAdotantes
adicionarAdotante ad lista
    | clienteExiste (idAdotante ad) lista = Nothing
    | otherwise = do
        valido <- validarAdotante ad
        Just (lista ++ [valido])

encontrarAdotante :: Int -> ListaDeAdotantes -> Maybe Adotante
encontrarAdotante i = find ((== i) . idAdotante)

proximoIdAdotante :: ListaDeAdotantes -> Int
proximoIdAdotante = (+ 1) . foldr (max . idAdotante) 0

removerAdotante :: Int -> ListaDeAdotantes -> Maybe ListaDeAdotantes
removerAdotante i lista = do
    ad <- encontrarAdotante i lista
    exigir (numeroAdocoes ad == 0) "o adotante ja possui adocoes"
    Just (filter ((/= i) . idAdotante) lista)

atualizarAdotante :: Int -> (Adotante -> Adotante) -> ListaDeAdotantes -> Maybe ListaDeAdotantes
atualizarAdotante i f lista = do
    atual <- encontrarAdotante i lista
    let novo = f atual
    exigir (idAdotante novo == i) "o ID de um adotante nao pode ser alterado"
    valido <- validarAdotante novo
    Just (map (\ad -> if idAdotante ad == i then valido else ad) lista)

atualizarNomeAdotante :: Int -> String -> ListaDeAdotantes -> Maybe ListaDeAdotantes
atualizarNomeAdotante i n =
    atualizarAdotante i (\ad -> ad { nomeAdotante = n })

atualizarTelefone :: Int -> String -> ListaDeAdotantes -> Maybe ListaDeAdotantes
atualizarTelefone i t =
    atualizarAdotante i (\ad -> ad { telefone = t })

realizarAdocao :: Int -> Int -> ListaDeAnimais -> ListaDeAdotantes -> ListaDeAdocoes -> (ListaDeAnimais, ListaDeAdotantes, ListaDeAdocoes)
realizarAdocao animalId clienteId listaA listaAd listaAdoc
    | not (animalExiste animalId listaA)   = (listaA, listaAd, listaAdoc)
    | not (clienteExiste clienteId listaAd) = (listaA, listaAd, listaAdoc)
    | estaAdotado animalId listaA           = (listaA, listaAd, listaAdoc)
    | otherwise =
        let novosAnimais   = marcarComoAdotado animalId listaA
            novosAdotantes = adicionarAdocoes clienteId 1 listaAd
            novaAdocao     = Adocao animalId clienteId
        in (novosAnimais, novosAdotantes, novaAdocao : listaAdoc)

-- Cancela uma adoção e repõe o estado anterior das três listas.

cancelarAdocao :: Int -> Int -> ListaDeAnimais -> ListaDeAdotantes -> ListaDeAdocoes
               -> Maybe (ListaDeAnimais, ListaDeAdotantes, ListaDeAdocoes)
cancelarAdocao animalId clienteId listaA listaAd listaAdoc
    | not (animalExiste animalId listaA) = Nothing
    | not (clienteExiste clienteId listaAd) = Nothing
    | not (estaAdotado animalId listaA) = Nothing
    | not (adocaoExiste animalId clienteId listaAdoc) = Nothing
    | otherwise = Just
        ( marcarComoDisponivel animalId listaA
        , removerAdocoes clienteId listaAd
        , removerAdocao animalId clienteId listaAdoc
        )

adocaoExiste :: Int -> Int -> ListaDeAdocoes -> Bool
adocaoExiste animalId clienteId = any corresponde
  where
    corresponde (Adocao a c) = a == animalId && c == clienteId

removerAdocoes :: Int -> ListaDeAdotantes -> ListaDeAdotantes
removerAdocoes clienteId = map diminuir
  where
    diminuir ad
        | idAdotante ad == clienteId && numeroAdocoes ad > 0 =
            ad { numeroAdocoes = numeroAdocoes ad - 1 }
        | otherwise = ad

removerAdocao :: Int -> Int -> ListaDeAdocoes -> ListaDeAdocoes
removerAdocao animalId clienteId = removePrimeira
  where
    removePrimeira [] = []
    removePrimeira (ad@(Adocao a c) : resto)
        | a == animalId && c == clienteId = resto
        | otherwise = ad : removePrimeira resto

totalDeAdocoes :: ListaDeAdotantes -> Int
totalDeAdocoes = foldr (\ad total -> numeroAdocoes ad + total) 0

animaisDeAdotante :: Int -> ListaDeAdocoes -> [Int]
animaisDeAdotante _ [] = []
animaisDeAdotante clienteId (Adocao animId adotId : xs)
    | adotId == clienteId = animId : animaisDeAdotante clienteId xs
    | otherwise           = animaisDeAdotante clienteId xs

-- Pesquisa de animais

procurarPorNome :: String -> ListaDeAnimais -> ListaDeAnimais
procurarPorNome procurado = filter ((== procurado) . nome)

procurarPorEspecie :: Especie -> ListaDeAnimais -> ListaDeAnimais
procurarPorEspecie procurada = filter ((== procurada) . especie)

procurarPorSexo :: Sexo -> ListaDeAnimais -> ListaDeAnimais
procurarPorSexo procurado = filter ((== procurado) . sexo)

procurarPorPorte :: Porte -> ListaDeAnimais -> ListaDeAnimais
procurarPorPorte procurado = filter ((== procurado) . porte)

procurarPorIdade :: Int -> ListaDeAnimais -> ListaDeAnimais
procurarPorIdade procurada = filter ((== procurada) . idade)

procurarPorCaracteristicas :: Especie -> Sexo -> Porte -> Int -> ListaDeAnimais -> ListaDeAnimais
procurarPorCaracteristicas e s p i =
    procurarPorEspecie e .
    procurarPorSexo s .
    procurarPorPorte p .
    procurarPorIdade i


-- Mensagens de erro

mensagemErro :: ErroDominio -> String
mensagemErro AnimalInexistente =
    "Erro: o animal nao existe"

mensagemErro AdotanteInexistente =
    "Erro: o adotante nao existe"

mensagemErro AnimalJaAdotado =
    "Erro: o animal ja foi adotado"

mensagemErro IdDuplicado =
    "Erro: ja existe um registo com esse ID"

mensagemErro IdInvalido =
    "Erro: o ID tem de ser positivo"

mensagemErro IdadeInvalida =
    "Erro: a idade nao pode ser negativa"

mensagemErro NomeVazio =
    "Erro: o nome nao pode estar vazio"

mensagemErro TelefoneInvalido =
    "Erro: o telefone tem de ter 9 digitos"

mensagemErro EstadoInicialInvalido =
    "Erro: o estado inicial e invalido"

mensagemErro IdAlterado =
    "Erro: o ID nao pode ser alterado"

mensagemErro (FicheiroInexistente caminho) =
    "Erro: o ficheiro nao existe: " ++ caminho

mensagemErro (ErroLeitura caminho) =
    "Erro: nao foi possivel ler o ficheiro: " ++ caminho

mensagemErro (ErroEscrita caminho) =
    "Erro: nao foi possivel escrever no ficheiro: " ++ caminho

mensagemErro (ErroParsing caminho linha motivo) =
    "Erro no ficheiro " ++ caminho ++
    ", linha " ++ show linha ++ ": " ++ motivo

mensagemErro NumeroAdocoesInvalido =
    "Erro: o numero de adocoes nao pode ser negativo"

mensagemErro AdocaoDuplicada =
    "Erro: existem varias adocoes para o mesmo animal"

mensagemErro EstadoAdocaoInvalido =
    "Erro: o estado de adocao do animal e inconsistente"

mensagemErro ContadorAdocoesInconsistente =
    "Erro: o contador de adocoes nao corresponde aos registos"


-- Gestão de animais

encontrarAnimal :: Int -> ListaDeAnimais -> Either ErroDominio Animal
encontrarAnimal i lista =
    case filter ((== i) . idAnimal) lista of
        (a:_) -> Right a
        []    -> Left AnimalInexistente

exigir :: Bool -> String -> Maybe ()
exigir True  _ = Just ()
exigir False _ = Nothing

exigirE :: Bool -> ErroDominio -> Either ErroDominio ()
exigirE True  _    = Right ()
exigirE False erro = Left erro

validarAnimal :: Animal -> Either ErroDominio Animal
validarAnimal a = do
    exigirE (idAnimal a > 0)      IdInvalido
    exigirE (not (null (nome a))) NomeVazio
    exigirE (idade a >= 0)        IdadeInvalida
    return a

proximoIdAnimal :: ListaDeAnimais -> Int
proximoIdAnimal = (+ 1) . foldr (max . idAnimal) 0

adicionarAnimal :: Animal -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
adicionarAnimal a lista
    | animalExiste (idAnimal a) lista = Left IdDuplicado
    | otherwise = do
        valido <- validarAnimal a
        return (lista ++ [valido])

removerAnimal :: Int -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
removerAnimal i lista = do
    a <- encontrarAnimal i lista
    if adotado a
        then Left AnimalJaAdotado
        else Right (filter ((/= i) . idAnimal) lista)

atualizarAnimal :: Int -> (Animal -> Animal) -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
atualizarAnimal i f lista = do
    atual <- encontrarAnimal i lista
    let novo = f atual
    exigirE (idAnimal novo == i) IdAlterado
    _ <- validarAnimal novo
    return (map (\a -> if idAnimal a == i then novo else a) lista)

atualizarNome :: Int -> String -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
atualizarNome i n =
    atualizarAnimal i (\a -> a { nome = n })

atualizarIdade :: Int -> Int -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
atualizarIdade i x =
    atualizarAnimal i (\a -> a { idade = x })

atualizarPorte :: Int -> Porte -> ListaDeAnimais -> Either ErroDominio ListaDeAnimais
atualizarPorte i p =
    atualizarAnimal i (\a -> a { porte = p })


-- Disponibilidade e estatísticas

nomesDisponiveis :: ListaDeAnimais -> [String]
nomesDisponiveis = map nome . filter (not . adotado)

disponiveisDaEspecie :: Especie -> ListaDeAnimais -> ListaDeAnimais
disponiveisDaEspecie e =
    obterAnimaisDisponiveis . procurarPorEspecie e

quantosDisponiveis :: ListaDeAnimais -> Int
quantosDisponiveis = foldr contar 0
  where
    contar a total
        | not (adotado a) = total + 1
        | otherwise      = total

nomesAdotadosPor :: Int -> ListaDeAdocoes -> ListaDeAnimais -> [String]
nomesAdotadosPor c adocoes =
    map nome . filter ((`elem` ids) . idAnimal)
  where
    ids = map adocaoAnimalId
              (filter ((== c) . adocaoAdotanteId) adocoes)

totalAnimais :: ListaDeAnimais -> Int
totalAnimais = foldr contar 0
  where
    contar _ total = total + 1

totalAnimaisAdotados :: ListaDeAnimais -> Int
totalAnimaisAdotados = foldr contar 0
  where
    contar a total
        | adotado a = total + 1
        | otherwise = total

somaIdades :: ListaDeAnimais -> Int
somaIdades = foldl somar 0
  where
    somar total a = total + idade a

idadeMaxima :: ListaDeAnimais -> Maybe Int
idadeMaxima [] = Nothing
idadeMaxima (a:xs) = Just (foldl maior (idade a) xs)
  where
    maior atual animal = max atual (idade animal)

idadeMinima :: ListaDeAnimais -> Maybe Int
idadeMinima [] = Nothing
idadeMinima (a:xs) = Just (foldl menor (idade a) xs)
  where
    menor atual animal = min atual (idade animal)

contarPor :: Eq b => (Animal -> b) -> ListaDeAnimais -> [(b, Int)]
contarPor criterio = foldr (incrementar . criterio) []
  where
    incrementar k [] = [(k, 1)]
    incrementar k ((k', n) : resto)
        | k == k'   = (k', n + 1) : resto
        | otherwise = (k', n) : incrementar k resto

contarPorEspecie :: ListaDeAnimais -> [(Especie, Int)]
contarPorEspecie = contarPor especie

contarPorPorte :: ListaDeAnimais -> [(Porte, Int)]
contarPorPorte = contarPor porte

contarPorSexo :: ListaDeAnimais -> [(Sexo, Int)]
contarPorSexo = contarPor sexo

mediaIdade :: ListaDeAnimais -> Maybe Double
mediaIdade [] = Nothing
mediaIdade animais =
    Just (fromIntegral (somaIdades animais) /
          fromIntegral (totalAnimais animais))

taxaDeAdocao :: ListaDeAnimais -> Maybe Double
taxaDeAdocao [] = Nothing
taxaDeAdocao animais =
    Just (100 * fromIntegral (totalAnimaisAdotados animais) /
          fromIntegral (totalAnimais animais))

numeroAdocoesDe :: Int -> ListaDeAdocoes -> Int
numeroAdocoesDe c =
    length . filter ((== c) . adocaoAdotanteId)

adotanteComMaisAdocoes :: ListaDeAdotantes -> ListaDeAdocoes -> Maybe Adotante
adotanteComMaisAdocoes ads adocoes = foldr melhor Nothing ads
  where
    total = (`numeroAdocoesDe` adocoes) . idAdotante

    melhor ad Nothing = Just ad
    melhor ad (Just atual)
        | total ad >= total atual = Just ad
        | otherwise               = Just atual


-- Validação do estado completo do sistema

-- Verifica se uma lista não possui elementos duplicados

semDuplicados :: Eq a => [a] -> Bool
semDuplicados [] = True
semDuplicados (x:xs)
    | x `elem` xs = False
    | otherwise   = semDuplicados xs


-- Valida individualmente todos os animais

validarListaAnimais :: ListaDeAnimais -> Either ErroDominio ()
validarListaAnimais [] = Right ()
validarListaAnimais (a:xs) = do
    _ <- validarAnimal a
    validarListaAnimais xs


-- Valida individualmente todos os adotantes

validarListaAdotantes :: ListaDeAdotantes -> Either ErroDominio ()
validarListaAdotantes [] = Right ()
validarListaAdotantes (ad:xs) = do
    _ <- validarAdotanteE ad
    validarListaAdotantes xs


-- Verifica se os animais e adotantes das adoções existem

validarReferenciasAdocoes :: ListaDeAnimais
                         -> ListaDeAdotantes
                         -> ListaDeAdocoes
                         -> Either ErroDominio ()
validarReferenciasAdocoes _ _ [] = Right ()
validarReferenciasAdocoes animais adotantes (ad:xs) = do
    exigirE (animalExiste (adocaoAnimalId ad) animais)
            AnimalInexistente

    exigirE (clienteExiste (adocaoAdotanteId ad) adotantes)
            AdotanteInexistente

    validarReferenciasAdocoes animais adotantes xs


-- Verifica se o estado dos animais corresponde às adoções

validarEstadoAdocoes :: ListaDeAnimais
                     -> ListaDeAdocoes
                     -> Either ErroDominio ()
validarEstadoAdocoes animais adocoes =
    exigirE (all estadoCorreto animais) EstadoAdocaoInvalido
  where
    ids = map adocaoAnimalId adocoes

    estadoCorreto a =
        adotado a == (idAnimal a `elem` ids)


-- Verifica se os contadores dos adotantes estão corretos

validarContadoresAdocoes :: ListaDeAdotantes
                        -> ListaDeAdocoes
                        -> Either ErroDominio ()
validarContadoresAdocoes adotantes adocoes =
    exigirE (all contadorCorreto adotantes)
            ContadorAdocoesInconsistente
  where
    contadorCorreto ad =
        numeroAdocoes ad ==
        numeroAdocoesDe (idAdotante ad) adocoes


-- Valida o estado completo do sistema

validarEstado :: Estado -> Either ErroDominio Estado
validarEstado estado@(animais, adotantes, adocoes) = do

    validarListaAnimais animais

    validarListaAdotantes adotantes

    exigirE (semDuplicados (map idAnimal animais))
            IdDuplicado

    exigirE (semDuplicados (map idAdotante adotantes))
            IdDuplicado

    validarReferenciasAdocoes animais adotantes adocoes

    exigirE (semDuplicados (map adocaoAnimalId adocoes))
            AdocaoDuplicada

    validarEstadoAdocoes animais adocoes

    validarContadoresAdocoes adotantes adocoes

    return estado