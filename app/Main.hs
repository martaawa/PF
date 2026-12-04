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

    putStrLn ""
    putStrLn "6. Verificação da Disponibilidade dos Animais:"
    mostrarDisponibilidade novosAnimais

    putStrLn ""
    putStrLn "7. Estatísticas com Folds:"
    mostrarFolds novosAnimais novosAdotantes

    putStrLn "8. Registo, adoção e cancelamento:"
    mostrarCicloAdocao novosAnimais novosAdotantes novasAdocoes

    putStrLn "=================================================="

mostrarCicloAdocao :: ListaDeAnimais -> ListaDeAdotantes -> ListaDeAdocoes -> IO ()
mostrarCicloAdocao animais adotantes adocoes =
    case (adicionarAnimal animalNovo animais, adicionarAdotante adotanteNovo adotantes) of
        (Left erro, _) -> putStrLn (mensagemErro erro)
        (_, Nothing) -> putStrLn "Não foi possível registar o adotante."
        (Right registados, Just clientes) -> do
            let animalId = idAnimal animalNovo
                clienteId = idAdotante adotanteNovo
                (adotados, clientesAtualizados, historico) =
                    realizarAdocao animalId clienteId registados clientes adocoes
            putStrLn ("Animais adotados por " ++ nomeAdotante adotanteNovo ++ ":")
            print (nomesAdotadosPor clienteId historico adotados)
            putStrLn "Total de adoções após o registo:"
            print (totalDeAdocoes clientesAtualizados)
            case cancelarAdocao animalId clienteId adotados clientesAtualizados historico of
                Nothing -> putStrLn "Não foi possível cancelar a adoção."
                Just (disponiveis, clientesFinais, _) -> do
                    putStrLn "Animais disponíveis após o cancelamento:"
                    print (nomesDisponiveis disponiveis)
                    putStrLn "Total de adoções após o cancelamento:"
                    print (totalDeAdocoes clientesFinais)


-- Pesquisa e filtragem de animais

mostrarPesquisas :: ListaDeAnimais -> IO ()
mostrarPesquisas animais = do
    putStrLn ""
    putStrLn "Pesquisa por nome (Jack):"
    print (procurarPorNome "Jack" animais)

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


-- Verificacao da disponibilidade dos animais

mostrarDisponibilidade :: ListaDeAnimais -> IO ()
mostrarDisponibilidade animais = do
    putStrLn ""
    putStrLn "O animal com ID 1 está disponível?"
    print (estaDisponivel 1 animais)

    putStrLn ""
    putStrLn "O animal com ID 3 está disponível?"
    print (estaDisponivel 3 animais)

    putStrLn ""
    putStrLn "O animal com ID 100 está disponível?"
    print (estaDisponivel 100 animais)

    putStrLn ""
    putStrLn "Animais disponíveis:"
    print (obterAnimaisDisponiveis animais)

    putStrLn ""
    putStrLn "Animais adotados:"
    print (obterAnimaisAdotados animais)

    putStrLn ""
    putStrLn "Nomes dos animais disponíveis:"
    print (nomesDisponiveis animais)

    putStrLn ""
    putStrLn "Número de animais disponíveis:"
    print (quantosDisponiveis animais)

    putStrLn ""


-- Estatisticas com folds

mostrarFolds :: ListaDeAnimais -> ListaDeAdotantes -> IO ()
mostrarFolds animais adotantes = do
    putStrLn ""
    putStrLn "Total de animais:"
    print (totalAnimais animais)

    putStrLn ""
    putStrLn "Total de animais adotados:"
    print (totalAnimaisAdotados animais)

    putStrLn ""
    putStrLn "Total de animais disponíveis:"
    print (quantosDisponiveis animais)

    putStrLn ""
    putStrLn "Soma das idades:"
    print (somaIdades animais)

    putStrLn ""
    putStrLn "Idade máxima:"
    print (idadeMaxima animais)

    putStrLn ""
    putStrLn "Idade mínima:"
    print (idadeMinima animais)

    putStrLn ""
    putStrLn "Média das idades:"
    print (mediaIdade animais)

    putStrLn ""
    putStrLn "Taxa de adoção (%):"
    print (taxaDeAdocao animais)

    putStrLn ""
    putStrLn "Total de adoções:"
    print (totalDeAdocoes adotantes)

    putStrLn ""
