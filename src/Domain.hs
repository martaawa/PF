module Domain where

import Model hiding (IdDuplicado)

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

realizarAdocao :: Int -> Int -> ListaDeAnimais -> ListaDeAdotantes -> ListaDeAdocoes -> (ListaDeAnimais, ListaDeAdotantes, ListaDeAdocoes)
realizarAdocao animalId clienteId listaA listaAd listaAdoc
    | not (animalExiste animalId listaA)    = (listaA, listaAd, listaAdoc)
    | not (clienteExiste clienteId listaAd)  = (listaA, listaAd, listaAdoc)
    | estaAdotado animalId listaA            = (listaA, listaAd, listaAdoc)
    | otherwise =
        let novosAnimais   = marcarComoAdotado animalId listaA
            novosAdotantes = adicionarAdocoes clienteId 1 listaAd
            novaAdocao     = Adocao animalId clienteId
        in (novosAnimais, novosAdotantes, novaAdocao : listaAdoc)

totalDeAdocoes :: ListaDeAdotantes -> Int
totalDeAdocoes = foldr (\ad total -> numeroAdocoes ad + total) 0

animaisDeAdotante :: Int -> ListaDeAdocoes -> [Int]
animaisDeAdotante _ [] = []
animaisDeAdotante clienteId (Adocao animId adotId : xs)
    | adotId == clienteId = animId : animaisDeAdotante clienteId xs
    | otherwise           = animaisDeAdotante clienteId xs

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


data ErroAnimal
    = IdDuplicado Int
    | AnimalNaoEncontrado Int
    | AnimalAdotadoNaoRemovivel Int
    | DadosInvalidos String
    deriving (Show,Eq)

mensagemErroAnimal :: ErroAnimal -> String
mensagemErroAnimal (IdDuplicado i)               = "Erro: Ja existe um animal com este ID" ++ show i
mensagemErroAnimal (AnimalNaoEncontrado i)       = "Erro: nao existe nenhum animal com ID" ++ show i
mensagemErroAnimal (AnimalAdotadoNaoRemovivel i) = "Erro: o animal com ID" ++ show i ++" ja foi adotado e nao pode ser removido"
mensagemErroAnimal (DadosInvalidos motivo)       = "Erro: dados invalidos (" ++ motivo ++ " )"

encontrarAnimal :: Int -> ListaDeAnimais -> Either ErroAnimal Animal
encontrarAnimal i lista =
    case filter ((== i) . idAnimal) lista of
        (a:_) -> Right a
        []    -> Left (AnimalNaoEncontrado i)

exigir :: Bool -> String -> Either ErroAnimal ()
exigir True  _      = Right ()
exigir False motivo = Left (DadosInvalidos motivo)

validarAnimal :: Animal -> Either ErroAnimal Animal
validarAnimal a = do
    exigir (idAnimal a > 0) "o ID tem de ser positivo"
    exigir (not (null (nome a))) "o nome nao pode estar vazio"
    exigir (idade a >= 0) "a idade nao pode ser negativa"
    return a


proximoIdAnimal :: ListaDeAnimais -> Int
proximoIdAnimal = (+ 1) . foldr (max . idAnimal) 0


adicionarAnimal :: Animal -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
adicionarAnimal a lista
    | animalExiste (idAnimal a) lista = Left (IdDuplicado (idAnimal a))
    | otherwise = do
        valido <- validarAnimal a
        return (lista ++ [valido])


removerAnimal :: Int -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
removerAnimal i lista = do
    a <- encontrarAnimal i lista
    if adotado a
        then Left (AnimalAdotadoNaoRemovivel i)
        else Right (filter ((/= i) . idAnimal) lista)


atualizarAnimal :: Int -> (Animal -> Animal) -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
atualizarAnimal i f lista = do
    atual <- encontrarAnimal i lista
    let novo = f atual
    exigir (idAnimal novo == i) "o ID de um animal nao pode ser alterado"
    _ <- validarAnimal novo
    return (map (\a -> if idAnimal a == i then novo else a) lista)


atualizarNome :: Int -> String -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
atualizarNome i n = atualizarAnimal i (\a -> a { nome = n })

atualizarIdade :: Int -> Int -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
atualizarIdade i x = atualizarAnimal i (\a -> a { idade = x })

atualizarPorte :: Int -> Porte -> ListaDeAnimais -> Either ErroAnimal ListaDeAnimais
atualizarPorte i p = atualizarAnimal i (\a -> a { porte = p })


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
    ids = map adocaoAnimalId (filter ((== c) . adocaoAdotanteId) adocoes)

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
numeroAdocoesDe c = length . filter ((== c) . adocaoAdotanteId)

adotanteComMaisAdocoes :: ListaDeAdotantes -> ListaDeAdocoes -> Maybe Adotante
adotanteComMaisAdocoes ads adocoes = foldr melhor Nothing ads
  where
    total = (`numeroAdocoesDe` adocoes) . idAdotante
    melhor ad Nothing = Just ad
    melhor ad (Just atual)
        | total ad >= total atual = Just ad
        | otherwise               = Just atual