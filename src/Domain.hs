module Domain where

import Model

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
