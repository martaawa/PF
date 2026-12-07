module Persistencia where

import Model
import Domain (validarEstado)
import Parsing
import Control.Exception (try, IOException, evaluate)
import System.IO.Error (isDoesNotExistError)
import System.Directory (createDirectoryIfMissing)

-- Caminhos dos ficheiros de dados

ficheiroAnimais :: FilePath
ficheiroAnimais = "data/animais.txt"

ficheiroAdotantes :: FilePath
ficheiroAdotantes = "data/adotantes.txt"

ficheiroAdocoes :: FilePath
ficheiroAdocoes = "data/adocoes.txt"


-- Leitura segura de um ficheiro

lerFicheiro :: FilePath -> IO (Either ErroDominio String)
lerFicheiro caminho = do

    resultado <- try (lerConteudo caminho)
                 :: IO (Either IOException String)

    case resultado of
        Left erro
            | isDoesNotExistError erro ->
                return (Left (FicheiroInexistente caminho))

            | otherwise ->
                return (Left (ErroLeitura caminho))

        Right conteudo ->
            return (Right conteudo)

  where
    lerConteudo ficheiro = do
        conteudo <- readFile ficheiro
        _ <- evaluate (length conteudo)
        return conteudo


-- Escrita segura de um ficheiro

escreverFicheiro :: FilePath -> String
                 -> IO (Either ErroDominio ())
escreverFicheiro caminho conteudo = do

    resultado <- try (writeFile caminho conteudo)
                 :: IO (Either IOException ())

    case resultado of
        Left _ ->
            return (Left (ErroEscrita caminho))

        Right () ->
            return (Right ())


-- Carregar o estado completo do sistema

carregarEstado :: IO (Either ErroDominio Estado)
carregarEstado = do

    resultadoA <- lerFicheiro ficheiroAnimais

    resultadoAd <- lerFicheiro ficheiroAdotantes

    resultadoAdoc <- lerFicheiro ficheiroAdocoes

    return (converterEstado resultadoA resultadoAd resultadoAdoc)

  where
    converterEstado resultadoA resultadoAd resultadoAdoc = do

        textoA <- resultadoA

        textoAd <- resultadoAd

        textoAdoc <- resultadoAdoc

        parseEstado
            (ficheiroAnimais, textoA)
            (ficheiroAdotantes, textoAd)
            (ficheiroAdocoes, textoAdoc)


-- Verificar se os dados podem ser guardados no formato escolhido

validarFormato :: Estado -> Either ErroDominio Estado
validarFormato estado =
    case parseEstado
            (ficheiroAnimais, textoA)
            (ficheiroAdotantes, textoAd)
            (ficheiroAdocoes, textoAdoc) of

        Left erro -> Left erro

        Right convertido
            | convertido == estado -> Right estado
            | otherwise -> Left EstadoInicialInvalido

  where
    (textoA, textoAd, textoAdoc) = serializarEstado estado


-- Guardar o estado completo do sistema

guardarEstado :: Estado -> IO (Either ErroDominio ())
guardarEstado estado =

    case validarEstado estado >>= validarFormato of

        Left erro ->
            return (Left erro)

        Right estadoValido -> do

            resultadoPasta <- try
                (createDirectoryIfMissing True "data")
                :: IO (Either IOException ())

            case resultadoPasta of

                Left _ ->
                    return (Left (ErroEscrita "data"))

                Right () ->
                    guardarFicheiros estadoValido


-- Guardar as tres listas nos respetivos ficheiros

guardarFicheiros :: Estado -> IO (Either ErroDominio ())
guardarFicheiros estado = do

    resultadoA <- escreverFicheiro ficheiroAnimais textoA

    case resultadoA of

        Left erro ->
            return (Left erro)

        Right () -> do

            resultadoAd <- escreverFicheiro
                           ficheiroAdotantes textoAd

            case resultadoAd of

                Left erro ->
                    return (Left erro)

                Right () ->
                    escreverFicheiro ficheiroAdocoes textoAdoc

  where
    (textoA, textoAd, textoAdoc) = serializarEstado estado