module Apresentacao where

import Model
import Domain
import Persistencia
import Text.Read (readMaybe)


-- Iniciar a aplicacao

executarDemonstracao :: IO ()
executarDemonstracao = do

    putStrLn "=================================================="
    putStrLn "  SISTEMA DE GESTAO DE ANIMAIS DOMESTICOS (UTAD)"
    putStrLn "=================================================="

    resultado <- carregarEstado

    case resultado of

        Left erro ->
            putStrLn (mensagemErro erro)

        Right estado -> do
            putStrLn "Dados carregados com sucesso."
            menu estado


-- Menu principal

menu :: Estado -> IO ()
menu estado@(animais, adotantes, adocoes) = do

    putStrLn ""
    putStrLn "============== MENU PRINCIPAL =============="
    putStrLn "1. Listar animais"
    putStrLn "2. Listar animais disponiveis"
    putStrLn "3. Listar animais adotados"
    putStrLn "4. Listar adotantes"
    putStrLn "5. Listar adocoes"
    putStrLn "6. Pesquisar animal por nome"
    putStrLn "7. Realizar adocao"
    putStrLn "8. Cancelar adocao"
    putStrLn "9. Mostrar estatisticas"
    putStrLn "10. Guardar dados"
    putStrLn "11. Registar adotante"
    putStrLn "12. Remover adotante"
    putStrLn "13. Registar animal"
    putStrLn "0. Sair"
    putStrLn "============================================"
    putStrLn "Escolhe uma opcao:"

    opcao <- getLine

    case opcao of

        "1" -> do
            mostrarLista animais
            menu estado

        "2" -> do
            mostrarLista (obterAnimaisDisponiveis animais)
            menu estado

        "3" -> do
            mostrarLista (obterAnimaisAdotados animais)
            menu estado

        "4" -> do
            mostrarLista adotantes
            menu estado

        "5" -> do
            mostrarLista adocoes
            menu estado

        "6" -> do
            pesquisarAnimal animais
            menu estado

        "7" ->
            executarAdocao estado

        "8" ->
            executarCancelamento estado

        "9" -> do
            mostrarEstatisticas estado
            menu estado

        "10" -> do
            guardarAlteracoes estado
            menu estado

        "11" -> 
            registarAdotante estado

        "12" -> 
            eliminarAdotante estado

        "13" ->
            registarAnimal estado

        "0" ->
            putStrLn "Programa terminado."

        _ -> do
            putStrLn "Opcao invalida."
            menu estado


-- Mostrar os elementos de uma lista

mostrarLista :: Show a => [a] -> IO ()
mostrarLista [] =
    putStrLn "Nao existem registos."

mostrarLista lista =
    mapM_ print lista


-- Leitura segura de um numero inteiro

lerInteiro :: String -> IO (Maybe Int)
lerInteiro mensagem = do

    putStrLn mensagem

    texto <- getLine

    return (readMaybe texto)


-- Pesquisa de animais

pesquisarAnimal :: ListaDeAnimais -> IO ()
pesquisarAnimal animais = do

    putStrLn "Introduz o nome do animal:"

    procurado <- getLine

    mostrarLista (procurarPorNome procurado animais)


-- Validar uma adocao

validarNovaAdocao :: Int -> Int -> Estado
                  -> Either ErroDominio Estado
validarNovaAdocao animalId adotanteId
                  (animais, adotantes, adocoes)

    | not (animalExiste animalId animais) =
        Left AnimalInexistente

    | not (clienteExiste adotanteId adotantes) =
        Left AdotanteInexistente

    | estaAdotado animalId animais =
        Left AnimalJaAdotado

    | otherwise =
        validarEstado
            (realizarAdocao animalId adotanteId
                            animais adotantes adocoes)


-- Realizar uma adocao

executarAdocao :: Estado -> IO ()
executarAdocao estado = do

    animalId <- lerInteiro "Introduz o ID do animal:"

    adotanteId <- lerInteiro "Introduz o ID do adotante:"

    case (animalId, adotanteId) of

        (Just a, Just ad) ->

            case validarNovaAdocao a ad estado of

                Left erro -> do
                    putStrLn (mensagemErro erro)
                    menu estado

                Right novoEstado ->
                    atualizarEstado estado novoEstado

        _ -> do
            putStrLn "Erro: os IDs devem ser numeros inteiros."
            menu estado


-- Cancelar uma adocao

executarCancelamento :: Estado -> IO ()
executarCancelamento estado@(animais, adotantes, adocoes) = do

    animalId <- lerInteiro "Introduz o ID do animal:"

    adotanteId <- lerInteiro "Introduz o ID do adotante:"

    case (animalId, adotanteId) of

        (Just a, Just ad) ->

            case cancelarAdocao a ad animais adotantes adocoes of

                Nothing -> do
                    putStrLn "Erro: nao foi possivel cancelar a adocao."
                    menu estado

                Just novoEstado ->
                    atualizarEstado estado novoEstado

        _ -> do
            putStrLn "Erro: os IDs devem ser numeros inteiros."
            menu estado

registarAdotante :: Estado -> IO ()
registarAdotante estado@(animais, adotantes, adocoes) = do
    
    putStrLn "Introduz o nome do adotante:"

    nomeNovo <- getLine

    putStrLn "Introduz o telefone do adotante (9 digitos):"

    telefoneNovo <- getLine

    let novo = Adotante (proximoIdAdotante adotantes)
                        nomeNovo telefoneNovo 0

    case adicionarAdotante novo adotantes of

        Nothing -> do
            putStrLn (either mensagemErro
                             (const "Erro: nao foi possivel registar o adotante.")
                             (validarAdotanteE novo))
            menu estado 
        
        Just novosAdotantes -> do
            putStrLn ("Novo adotante: " ++ nomeNovo ++ 
                      " (ID " ++ show (idAdotante novo) ++ ")")
            atualizarEstado estado (animais, novosAdotantes, adocoes)

eliminarAdotante :: Estado -> IO ()
eliminarAdotante estado@(animais, adotantes, adocoes) = do

    adotanteId <- lerInteiro "Introduz o ID do adotante a remover:"

    case adotanteId of

        Nothing -> do
            putStrLn "Erro: o ID deve ser um numero inteiro."
            menu estado

        Just i ->

            case removerAdotante i adotantes of
                
                Nothing -> do
                    putStrLn (if clienteExiste i adotantes
                                then "Erro: o adotante tem adocoes e nao pode ser removido."
                                else mensagemErro AdotanteInexistente)
                    menu estado

                Just novosAdotantes -> do
                    putStrLn ("Adotante com o ID " ++ show i ++ " removido.")
                    atualizarEstado estado (animais, novosAdotantes, adocoes)

-- Atualizar e guardar o estado

atualizarEstado :: Estado -> Estado -> IO ()
atualizarEstado estadoAnterior novoEstado = do

    resultado <- guardarEstado novoEstado

    case resultado of

        Left erro -> do
            putStrLn (mensagemErro erro)
            putStrLn "Nao foi possivel guardar as alteracoes."
            menu estadoAnterior

        Right () -> do
            putStrLn "Operacao realizada com sucesso."
            putStrLn "Dados guardados com sucesso."
            menu novoEstado


-- Guardar manualmente os dados

guardarAlteracoes :: Estado -> IO ()
guardarAlteracoes estado = do

    resultado <- guardarEstado estado

    case resultado of

        Left erro ->
            putStrLn (mensagemErro erro)

        Right () ->
            putStrLn "Dados guardados com sucesso."


-- Apresentar estatisticas

mostrarEstatisticas :: Estado -> IO ()
mostrarEstatisticas (animais, adotantes, adocoes) = do

    putStrLn ""
    putStrLn "============== ESTATISTICAS =============="

    putStrLn "Total de animais:"
    print (totalAnimais animais)

    putStrLn "Total de animais adotados:"
    print (totalAnimaisAdotados animais)

    putStrLn "Total de animais disponiveis:"
    print (quantosDisponiveis animais)

    putStrLn "Total de adotantes:"
    print (length adotantes)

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

    putStrLn "Numero de animais por especie:"
    print (contarPorEspecie animais)

    putStrLn "Numero de animais por porte:"
    print (contarPorPorte animais)

    putStrLn "Numero de animais por sexo:"
    print (contarPorSexo animais)

    putStrLn "Adotante com mais adocoes:"
    print (adotanteComMaisAdocoes adotantes adocoes)

    putStrLn "=========================================="

registarAnimal :: Estado -> IO ()
registarAnimal estado@(animais, adotantes, adocoes) = do
    putStrLn "Introduz o nome do animal:"
    nomeNovo <- getLine
    putStrLn "Introduz a especie (Cao, Gato, Tartaruga, Coelho, Passaro):"
    especieTexto <- getLine
    putStrLn "Introduz o sexo (Macho, Femea):"
    sexoTexto <- getLine
    putStrLn "Introduz o porte (Pequeno, Medio, Grande):"
    porteTexto <- getLine
    idadeNova <- lerInteiro "Introduz a idade do animal:"
    case (readMaybe especieTexto, readMaybe sexoTexto, readMaybe porteTexto, idadeNova) of
        (Just e, Just s, Just p, Just i) -> do
            let novo = Animal (proximoIdAnimal animais) e s nomeNovo p i False
            case adicionarAnimal novo animais of
                Left erro -> do
                    putStrLn (mensagemErro erro)
                    menu estado
                Right novosAnimais -> do
                    putStrLn ("Novo animal: " ++ nomeNovo ++ " (ID " ++ show (idAnimal novo) ++ ")")
                    atualizarEstado estado (novosAnimais, adotantes, adocoes)
        _ -> do
            putStrLn "Erro: especie, sexo, porte ou idade invalidos."
            menu estado