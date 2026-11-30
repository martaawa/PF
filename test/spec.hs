module Main where

import Model hiding (IdDuplicado)
import Dados
import Domain
import System.Exit (exitFailure)


-- Testes de Model e Dados

testesModel :: Bool
testesModel =
    length animaisIniciais == 10 &&
    length adotantesIniciais == 3 &&
    length adocoesIniciais == 4


-- Testes de Domain

testesDomain :: Bool
testesDomain =
    animalExiste 1 animaisIniciais &&
    not (animalExiste 99 animaisIniciais) &&
    clienteExiste 3 adotantesIniciais &&
    estaAdotado 2 animaisIniciais &&
    not (estaAdotado 1 animaisIniciais) &&
    length (obterAnimaisDisponiveis animaisIniciais) == 6 &&
    animaisDeAdotante 1 adocoesIniciais == [2, 10]


-- Teste de realizacao de adocao

testeRealizarAdocao :: Bool
testeRealizarAdocao =
    let (novosAnimais, novosAdotantes, novasAdocoes) =
            realizarAdocao 1 1 animaisIniciais adotantesIniciais adocoesIniciais
    in case novosAdotantes of
        (ad:_) -> estaAdotado 1 novosAnimais &&
                  numeroAdocoes ad == 3 &&
                  length novasAdocoes == 5
        []     -> False


-- Testes de pesquisa e filtragem

testePesquisaNome :: Bool
testePesquisaNome =
    map nome (procurarPorNome "Jack" animaisIniciais)
    == ["Jack"]


testePesquisaEspecie :: Bool
testePesquisaEspecie =
    map nome (procurarPorEspecie Cao animaisIniciais)
    == ["Jack", "Max", "Fifi", "Patuda"]


testePesquisaSexo :: Bool
testePesquisaSexo =
    map nome (procurarPorSexo Femea animaisIniciais)
    == ["Pompom", "Miona", "Pipoca", "Fifi", "Patuda"]


testePesquisaPorte :: Bool
testePesquisaPorte =
    map nome (procurarPorPorte Pequeno animaisIniciais)
    == ["Donatello", "Pompom", "Pipoca", "Fifi", "Blue"]


testePesquisaIdade :: Bool
testePesquisaIdade =
    map nome (procurarPorIdade 2 animaisIniciais)
    == ["Max", "Blue"]


testePesquisaCaracteristicas :: Bool
testePesquisaCaracteristicas =
    map nome (procurarPorCaracteristicas Cao Femea Pequeno 4 animaisIniciais)
    == ["Fifi"]


testeDisponiveisDaEspecie :: Bool
testeDisponiveisDaEspecie =
    disponiveisDaEspecie Gato animaisIniciais == []


-- Casos limite da pesquisa

testePesquisaListaVazia :: Bool
testePesquisaListaVazia =
    procurarPorEspecie Cao [] == []


testePesquisaSemResultados :: Bool
testePesquisaSemResultados =
    procurarPorNome "Inexistente" animaisIniciais == []


testeCaracteristicasSemResultados :: Bool
testeCaracteristicasSemResultados =
    procurarPorCaracteristicas Cao Femea Grande 10 animaisIniciais == []


-- Testes de disponibilidade dos animais

testeAnimalDisponivel :: Bool
testeAnimalDisponivel =
    estaDisponivel 1 animaisIniciais


testeAnimalIndisponivel :: Bool
testeAnimalIndisponivel =
    not (estaDisponivel 2 animaisIniciais)


testeAnimalInexistente :: Bool
testeAnimalInexistente =
    not (estaDisponivel 100 animaisIniciais)


testeDisponibilidadeListaVazia :: Bool
testeDisponibilidadeListaVazia =
    not (estaDisponivel 1 [])


testeAnimaisDisponiveis :: Bool
testeAnimaisDisponiveis =
    map nome (obterAnimaisDisponiveis animaisIniciais)
    == ["Jack", "Max", "Donatello", "Pipoca", "Fifi", "Patuda"]


testeAnimaisAdotados :: Bool
testeAnimaisAdotados =
    map nome (obterAnimaisAdotados animaisIniciais)
    == ["Teco", "Pompom", "Miona", "Blue"]


testeQuantidadeDisponiveis :: Bool
testeQuantidadeDisponiveis =
    quantosDisponiveis animaisIniciais == 6


testeDisponibilidadeAposAdocao :: Bool
testeDisponibilidadeAposAdocao =
    let (novosAnimais, _, _) =
            realizarAdocao 1 1 animaisIniciais adotantesIniciais adocoesIniciais
    in not (estaDisponivel 1 novosAnimais) &&
       quantosDisponiveis novosAnimais == 5


-- Testes de folds

testeTotalAnimais :: Bool
testeTotalAnimais =
    totalAnimais animaisIniciais == 10


testeTotalAnimaisAdotados :: Bool
testeTotalAnimaisAdotados =
    totalAnimaisAdotados animaisIniciais == 4


testeSomaIdades :: Bool
testeSomaIdades =
    somaIdades animaisIniciais == 63


testeIdadeMaxima :: Bool
testeIdadeMaxima =
    idadeMaxima animaisIniciais == Just 20


testeIdadeMinima :: Bool
testeIdadeMinima =
    idadeMinima animaisIniciais == Just 1


testeMediaIdade :: Bool
testeMediaIdade =
    mediaIdade animaisIniciais == Just 6.3


testeTaxaDeAdocao :: Bool
testeTaxaDeAdocao =
    taxaDeAdocao animaisIniciais == Just 40.0


testeTotalDeAdocoes :: Bool
testeTotalDeAdocoes =
    totalDeAdocoes adotantesIniciais == 4


-- Casos limite dos folds

testeFoldsListaVazia :: Bool
testeFoldsListaVazia =
    totalAnimais [] == 0 &&
    totalAnimaisAdotados [] == 0 &&
    somaIdades [] == 0 &&
    quantosDisponiveis [] == 0 &&
    totalDeAdocoes [] == 0 &&
    idadeMaxima [] == Nothing &&
    idadeMinima [] == Nothing &&
    mediaIdade [] == Nothing &&
    taxaDeAdocao [] == Nothing


-- Testes de situacoes de erro

testeAdocaoAnimalJaAdotado :: Bool
testeAdocaoAnimalJaAdotado =
    realizarAdocao 2 1 animaisIniciais
        adotantesIniciais adocoesIniciais
    == (animaisIniciais, adotantesIniciais, adocoesIniciais)


testeAdocaoIdInvalido :: Bool
testeAdocaoIdInvalido =
    realizarAdocao 99 1 animaisIniciais
        adotantesIniciais adocoesIniciais
    == (animaisIniciais, adotantesIniciais, adocoesIniciais)


testeAdicionarAnimalInvalido :: Bool
testeAdicionarAnimalInvalido =
    adicionarAnimal animalInvalido animaisIniciais
    == Left (DadosInvalidos "a idade nao pode ser negativa")


testeAdicionarAnimalIdDuplicado :: Bool
testeAdicionarAnimalIdDuplicado =
    adicionarAnimal animalDuplicado animaisIniciais
    == Left (IdDuplicado 1)
  where
    animalDuplicado = Animal 1 Cao Macho "Rex" Grande 3 False


-- Agrupamento dos testes de pesquisa

testesPesquisa :: Bool
testesPesquisa =
    testePesquisaNome &&
    testePesquisaEspecie &&
    testePesquisaSexo &&
    testePesquisaPorte &&
    testePesquisaIdade &&
    testePesquisaCaracteristicas &&
    testeDisponiveisDaEspecie &&
    testePesquisaListaVazia &&
    testePesquisaSemResultados &&
    testeCaracteristicasSemResultados


-- Agrupamento dos testes de disponibilidade

testesDisponibilidade :: Bool
testesDisponibilidade =
    testeAnimalDisponivel &&
    testeAnimalIndisponivel &&
    testeAnimalInexistente &&
    testeDisponibilidadeListaVazia &&
    testeAnimaisDisponiveis &&
    testeAnimaisAdotados &&
    testeQuantidadeDisponiveis &&
    testeDisponibilidadeAposAdocao


-- Agrupamento dos testes de folds

testesFolds :: Bool
testesFolds =
    testeTotalAnimais &&
    testeTotalAnimaisAdotados &&
    testeSomaIdades &&
    testeIdadeMaxima &&
    testeIdadeMinima &&
    testeMediaIdade &&
    testeTaxaDeAdocao &&
    testeTotalDeAdocoes &&
    testeFoldsListaVazia


-- Agrupamento dos testes de erro

testesErros :: Bool
testesErros =
    testeAdocaoAnimalJaAdotado &&
    testeAdocaoIdInvalido &&
    testeAdicionarAnimalInvalido &&
    testeAdicionarAnimalIdDuplicado


-- Execucao dos testes

main :: IO ()
main = do
    putStrLn "========================================"
    putStrLn "   EXECUTANDO TESTES (CABAL)   "
    putStrLn "========================================"

    putStrLn $ "Testes de Model / Dados: " ++ show testesModel
    putStrLn $ "Testes de Regras Domain: " ++ show testesDomain
    putStrLn $ "Teste Realizar Adocao: " ++ show testeRealizarAdocao

    putStrLn ""
    putStrLn "----- Pesquisa e Filtragem -----"

    putStrLn $ "Pesquisa por nome: " ++ show testePesquisaNome
    putStrLn $ "Pesquisa por especie: " ++ show testePesquisaEspecie
    putStrLn $ "Pesquisa por sexo: " ++ show testePesquisaSexo
    putStrLn $ "Pesquisa por porte: " ++ show testePesquisaPorte
    putStrLn $ "Pesquisa por idade: " ++ show testePesquisaIdade
    putStrLn $ "Pesquisa por caracteristicas: " ++ show testePesquisaCaracteristicas
    putStrLn $ "Disponiveis da especie: " ++ show testeDisponiveisDaEspecie
    putStrLn $ "Pesquisa em lista vazia: " ++ show testePesquisaListaVazia
    putStrLn $ "Pesquisa sem resultados: " ++ show testePesquisaSemResultados
    putStrLn $ "Caracteristicas sem resultados: " ++ show testeCaracteristicasSemResultados

    putStrLn ""
    putStrLn "----- Disponibilidade dos Animais -----"

    putStrLn $ "Animal disponivel: " ++ show testeAnimalDisponivel
    putStrLn $ "Animal indisponivel: " ++ show testeAnimalIndisponivel
    putStrLn $ "Animal inexistente: " ++ show testeAnimalInexistente
    putStrLn $ "Lista vazia: " ++ show testeDisponibilidadeListaVazia
    putStrLn $ "Animais disponiveis: " ++ show testeAnimaisDisponiveis
    putStrLn $ "Animais adotados: " ++ show testeAnimaisAdotados
    putStrLn $ "Quantidade de disponiveis: " ++ show testeQuantidadeDisponiveis
    putStrLn $ "Disponibilidade apos adocao: " ++ show testeDisponibilidadeAposAdocao

    putStrLn ""
    putStrLn "----- Testes de Folds -----"

    putStrLn $ "Total de animais: " ++ show testeTotalAnimais
    putStrLn $ "Total de adotados: " ++ show testeTotalAnimaisAdotados
    putStrLn $ "Soma das idades: " ++ show testeSomaIdades
    putStrLn $ "Idade maxima: " ++ show testeIdadeMaxima
    putStrLn $ "Idade minima: " ++ show testeIdadeMinima
    putStrLn $ "Media das idades: " ++ show testeMediaIdade
    putStrLn $ "Taxa de adocao: " ++ show testeTaxaDeAdocao
    putStrLn $ "Total de adocoes: " ++ show testeTotalDeAdocoes
    putStrLn $ "Folds em lista vazia: " ++ show testeFoldsListaVazia

    putStrLn ""
    putStrLn "----- Testes de Situacoes de Erro -----"

    putStrLn $ "Adocao de animal ja adotado: " ++ show testeAdocaoAnimalJaAdotado
    putStrLn $ "Adocao com ID invalido: " ++ show testeAdocaoIdInvalido
    putStrLn $ "Adicionar animal invalido: " ++ show testeAdicionarAnimalInvalido
    putStrLn $ "Adicionar animal com ID duplicado: " ++ show testeAdicionarAnimalIdDuplicado

    putStrLn "========================================"

    if testesModel &&
       testesDomain &&
       testeRealizarAdocao &&
       testesPesquisa &&
       testesDisponibilidade &&
       testesFolds &&
       testesErros
        then putStrLn "  RESULTADO: TODOS OS TESTES PASSARAM!  "
        else do
            putStrLn "  RESULTADO: EXISTEM TESTES A FALHAR!  "
            exitFailure

    putStrLn "========================================"