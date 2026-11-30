module Main where

import Model
import Dados
import Domain

main :: IO ()
main = do
    putStrLn "=================================================="
    putStrLn "  SISTEMA DE GESTÃO DE ANIMAIS DOMÉSTICOS (UTAD)  "
    putStrLn "=================================================="
    putStrLn ""
    putStrLn "1. Animais Disponíveis Inicialmente:"
    print (obterAnimaisDisponiveis animaisIniciais)
    putStrLn ""
    putStrLn "2. Adotantes Registados:"
    print adotantesIniciais
    putStrLn ""
    putStrLn "3. Realizar Adoção (Animal ID 1 pelo Cliente ID 1):"
    let (novosAnimais, novosAdotantes, novasAdocoes) = 
            realizarAdocao 1 1 animaisIniciais adotantesIniciais adocoesIniciais
    putStrLn "Animais atualizados:"
    print novosAnimais
    putStrLn "Adotantes atualizados:"
    print novosAdotantes
    putStrLn "Registo de Adoções:"
    print novasAdocoes
    putStrLn ""
    putStrLn "4. Animais Adotados pela Ana (Cliente ID 3):"
    print (animaisDeAdotante 3 novasAdocoes)
    putStrLn ""
    putStrLn "5. Pesquisa e Filtragem de Animais:"
    mostrarPesquisas novosAnimais
     putStrLn "=================================================="

mostrarPesquisas :: ListaDeAnimais -> IO ()
mostrarPesquisas lista = do
   putStrLn ""
   putStrLn "Pesquisa por nome (Jack):"
   print (procuararPorNome "Jack" animais)

   putStrLn ""
   putStrLn "Pesquisa por espécie (Cão):"
    print (procurarPorEspecie Cao animais)

    putStrLn ""
    putStrLn "Pesquisa por sexo (Fêmea):"
    print (procurarPorSexo Femea animais)

    putStrLn ""
    putStrLn "Pesquisa por porte (Pequeno):"
    print (procurarPorPorte Pequeno animais)

    putStrLn ""
    putStrLn "Pesquisa por idade (2 anos):"
    print (procurarPorIdade 2 animais)

    putStrLn ""
    putStrLn "Pesquisa por várias características:"
    print (procurarPorCaracteristicas Cao Femea Pequeno 4 animais)

    putStrLn ""
    putStrLn "Cães disponíveis para adoção:"
    print (disponiveisDaEspecie Cao animais)

    putStrLn ""
