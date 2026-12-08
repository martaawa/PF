module Parsing where

import Model
import Domain (validarAnimal, validarAdotanteE, validarEstado, mensagemErro)
import Text.Read (readMaybe)
import Data.List (intercalate)
import Data.Char (isSpace)

-- Separar os campos de uma linha

separarCampos :: String -> [String]
separarCampos [] = [""]
separarCampos (x:xs)
    | x == ';' = "" : separarCampos xs
    | otherwise = acrescentar x (separarCampos xs)
  where
    acrescentar c [] = [[c]]
    acrescentar c (p:ps) = (c:p) : ps


-- Conversao segura de valores

lerValor :: Read a => FilePath -> Int -> String
         -> String -> Either ErroDominio a
lerValor caminho linha campo valor =
    case readMaybe valor of
        Just v  -> Right v
        Nothing -> Left (ErroParsing caminho linha
                         ("Valor invalido no campo " ++ campo))


-- Associar um erro de validacao ao ficheiro e a linha

validarRegisto :: FilePath -> Int
               -> Either ErroDominio a
               -> Either ErroDominio a
validarRegisto caminho linha resultado =
    case resultado of
        Left erro -> Left (ErroParsing caminho linha
                           (mensagemErro erro))
        Right valor -> Right valor


-- Parsing de um animal

parseAnimal :: FilePath -> Int -> String
            -> Either ErroDominio Animal
parseAnimal caminho linha texto =
    case separarCampos texto of
        [i, e, s, n, p, idd, est] -> do

            identificador <- lerValor caminho linha "ID" i
            esp <- lerValor caminho linha "especie" e
            sex <- lerValor caminho linha "sexo" s
            por <- lerValor caminho linha "porte" p
            ida <- lerValor caminho linha "idade" idd
            estado <- lerValor caminho linha "adotado" est

            let animal = Animal identificador esp sex n
                                por ida estado

            validarRegisto caminho linha (validarAnimal animal)

        _ -> Left (ErroParsing caminho linha
                   "O animal deve possuir 7 campos")


-- Parsing de um adotante

parseAdotante :: FilePath -> Int -> String
              -> Either ErroDominio Adotante
parseAdotante caminho linha texto =
    case separarCampos texto of
        [i, n, t, qtd] -> do

            identificador <- lerValor caminho linha "ID" i
            quantidade <- lerValor caminho linha
                                  "numero de adocoes" qtd

            let adotante = Adotante identificador n t quantidade

            validarRegisto caminho linha
                           (validarAdotanteE adotante)

        _ -> Left (ErroParsing caminho linha
                   "O adotante deve possuir 4 campos")


-- Parsing de uma adocao

parseAdocao :: FilePath -> Int -> String
            -> Either ErroDominio Adocao
parseAdocao caminho linha texto =
    case separarCampos texto of
        [a, ad] -> do

            animalId <- lerValor caminho linha "ID do animal" a
            adotanteId <- lerValor caminho linha "ID do adotante" ad

            if animalId > 0 && adotanteId > 0
                then Right (Adocao animalId adotanteId)
                else Left (ErroParsing caminho linha
                           "Os IDs devem ser positivos")

        _ -> Left (ErroParsing caminho linha
                   "A adocao deve possuir 2 campos")


-- Parsing de uma lista de registos

parseLinhas :: (FilePath -> Int -> String -> Either ErroDominio a)
            -> FilePath -> String -> Either ErroDominio [a]
parseLinhas parser caminho texto =
    percorrer 1 (lines texto)
  where
    percorrer _ [] = Right []

    percorrer linha (x:xs) 
        | all isSpace x = percorrer (linha + 1) xs
        | otherwise = do
            registo <- parser caminho linha x
            restantes <- percorrer (linha + 1) xs
            return (registo : restantes)


-- Parsing da lista de animais

parseAnimais :: FilePath -> String
             -> Either ErroDominio ListaDeAnimais
parseAnimais = parseLinhas parseAnimal


-- Parsing da lista de adotantes

parseAdotantes :: FilePath -> String
               -> Either ErroDominio ListaDeAdotantes
parseAdotantes = parseLinhas parseAdotante


-- Parsing da lista de adocoes

parseAdocoes :: FilePath -> String
             -> Either ErroDominio ListaDeAdocoes
parseAdocoes = parseLinhas parseAdocao


-- Parsing e validacao do estado completo

parseEstado :: (FilePath, String)
            -> (FilePath, String)
            -> (FilePath, String)
            -> Either ErroDominio Estado
parseEstado (ficheiroA, textoA)
            (ficheiroAd, textoAd)
            (ficheiroAdoc, textoAdoc) = do

    animais <- parseAnimais ficheiroA textoA

    adotantes <- parseAdotantes ficheiroAd textoAd

    adocoes <- parseAdocoes ficheiroAdoc textoAdoc

    validarEstado (animais, adotantes, adocoes)


-- Conversao de um animal para texto

serializarAnimal :: Animal -> String
serializarAnimal a =
    intercalate ";"
        [ show (idAnimal a)
        , show (especie a)
        , show (sexo a)
        , nome a
        , show (porte a)
        , show (idade a)
        , show (adotado a)
        ]


-- Conversao de um adotante para texto

serializarAdotante :: Adotante -> String
serializarAdotante ad =
    intercalate ";"
        [ show (idAdotante ad)
        , nomeAdotante ad
        , telefone ad
        , show (numeroAdocoes ad)
        ]


-- Conversao de uma adocao para texto

serializarAdocao :: Adocao -> String
serializarAdocao ad =
    intercalate ";"
        [ show (adocaoAnimalId ad)
        , show (adocaoAdotanteId ad)
        ]


-- Conversao da lista de animais para texto

serializarAnimais :: ListaDeAnimais -> String
serializarAnimais = unlines . map serializarAnimal


-- Conversao da lista de adotantes para texto

serializarAdotantes :: ListaDeAdotantes -> String
serializarAdotantes = unlines . map serializarAdotante


-- Conversao da lista de adocoes para texto

serializarAdocoes :: ListaDeAdocoes -> String
serializarAdocoes = unlines . map serializarAdocao


-- Conversao do estado completo para texto

serializarEstado :: Estado -> (String, String, String)
serializarEstado (animais, adotantes, adocoes) =
    ( serializarAnimais animais
    , serializarAdotantes adotantes
    , serializarAdocoes adocoes
    )