module Apresentacao where

import Aplicacao
import Dados
import Domain
import Model

executarDemonstracao :: IO ()
executarDemonstracao = do
    putStrLn "=================================================="
    putStrLn "  SISTEMA DE GESTAO DE ANIMAIS DOMESTICOS (UTAD)"
    putStrLn "=================================================="
    let estadoInicial' = estadoInicial
        estadoAdotado = estadoDepoisDaAdocao estadoInicial'
    mostrarEstadoInicial estadoInicial'
    mostrarEstadoAdotado estadoAdotado
    mostrarPesquisas (animaisDoEstado estadoAdotado)
    mostrarDisponibilidade (animaisDoEstado estadoAdotado)
    mostrarEstatisticas estadoAdotado
    mostrarCicloSimba estadoAdotado
    putStrLn "=================================================="

mostrarEstadoInicial :: Estado -> IO ()
mostrarEstadoInicial (animais, adotantes, _) = do
    putStrLn ""
    putStrLn "1. Animais disponiveis inicialmente:"
    print (obterAnimaisDisponiveis animais)
    putStrLn ""
    putStrLn "2. Adotantes registados:"
    print adotantes

mostrarEstadoAdotado :: Estado -> IO ()
mostrarEstadoAdotado (animais, adotantes, adocoes) = do
    putStrLn ""
    putStrLn "3. Adocao do animal 1 pelo cliente 1:"
    putStrLn "Animais atualizados:"
    print animais
    putStrLn "Adotantes atualizados:"
    print adotantes
    putStrLn "Registos de adocao:"
    print adocoes
    putStrLn ""
    putStrLn "4. Animais adotados pela Ana (cliente 3):"
    print (animaisDeAdotante 3 adocoes)

mostrarPesquisas :: ListaDeAnimais -> IO ()
mostrarPesquisas animais = do
    putStrLn ""
    putStrLn "5. Pesquisa e filtragem de animais:"
    putStrLn "Por nome (Jack):"
    print (procurarPorNome "Jack" animais)
    putStrLn "Por especie (Cao):"
    print (procurarPorEspecie Cao animais)
    putStrLn "Por sexo (Femea):"
    print (procurarPorSexo Femea animais)
    putStrLn "Por porte (Pequeno):"
    print (procurarPorPorte Pequeno animais)
    putStrLn "Por idade (2 anos):"
    print (procurarPorIdade 2 animais)
    putStrLn "Por varias caracteristicas:"
    print (procurarPorCaracteristicas Cao Femea Pequeno 4 animais)
    putStrLn "Caes disponiveis para adocao:"
    print (disponiveisDaEspecie Cao animais)

mostrarDisponibilidade :: ListaDeAnimais -> IO ()
mostrarDisponibilidade animais = do
    putStrLn ""
    putStrLn "6. Verificacao da disponibilidade:"
    putStrLn "Animal 1 disponivel?"
    print (estaDisponivel 1 animais)
    putStrLn "Animal 3 disponivel?"
    print (estaDisponivel 3 animais)
    putStrLn "Animal 100 disponivel?"
    print (estaDisponivel 100 animais)
    putStrLn "Animais disponiveis:"
    print (obterAnimaisDisponiveis animais)
    putStrLn "Animais adotados:"
    print (obterAnimaisAdotados animais)
    putStrLn "Nomes disponiveis:"
    print (nomesDisponiveis animais)
    putStrLn "Numero de animais disponiveis:"
    print (quantosDisponiveis animais)

mostrarEstatisticas :: Estado -> IO ()
mostrarEstatisticas (animais, adotantes, _) = do
    putStrLn ""
    putStrLn "7. Estatisticas:"
    putStrLn "Total de animais:"
    print (totalAnimais animais)
    putStrLn "Total de animais adotados:"
    print (totalAnimaisAdotados animais)
    putStrLn "Total de animais disponiveis:"
    print (quantosDisponiveis animais)
    putStrLn "Soma das idades:"
    print (somaIdades animais)
    putStrLn "Idade maxima:"
    print (idadeMaxima animais)
    putStrLn "Idade minima:"
    print (idadeMinima animais)
    putStrLn "Media das idades:"
    print (mediaIdade animais)
    putStrLn "Taxa de adocao (%):"
    print (taxaDeAdocao animais)
    putStrLn "Total de adocoes:"
    print (totalDeAdocoes adotantes)

mostrarCicloSimba :: Estado -> IO ()
mostrarCicloSimba estado = do
    putStrLn ""
    putStrLn "8. Registo, adocao e cancelamento:"
    case estadoComSimbaECarlos estado of
        Left erro -> putStrLn (mensagemErro erro)
        Right estadoAdotado -> do
            let (animais, adotantes, adocoes) = estadoAdotado
                clienteId = idAdotante adotanteNovo
            putStrLn "Animais adotados por Carlos:"
            print (nomesAdotadosPor clienteId adocoes animais)
            putStrLn "Total de adocoes apos o registo:"
            print (totalDeAdocoes adotantes)
            case estadoDepoisDeCancelarSimba estadoAdotado of
                Nothing -> putStrLn "Nao foi possivel cancelar a adocao."
                Just (disponiveis, adotantesFinais, _) -> do
                    putStrLn "Nomes disponiveis apos o cancelamento:"
                    print (nomesDisponiveis disponiveis)
                    putStrLn "Total de adocoes apos o cancelamento:"
                    print (totalDeAdocoes adotantesFinais)

animaisDoEstado :: Estado -> ListaDeAnimais
animaisDoEstado (animais, _, _) = animais
