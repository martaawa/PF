module Main where

import Model
import Dados
import Domain
import Parsing
import Persistencia
import System.Exit (exitFailure)
import System.Directory
import System.IO (openTempFile, hClose)
import Control.Exception (bracket)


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
            realizarAdocao 1 1 animaisIniciais
                adotantesIniciais adocoesIniciais
    in case novosAdotantes of
        (ad:_) -> estaAdotado 1 novosAnimais &&
                  numeroAdocoes ad == 3 &&
                  length novasAdocoes == 5
        [] -> False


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
    map nome
        (procurarPorCaracteristicas Cao Femea Pequeno 4
            animaisIniciais)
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
    procurarPorCaracteristicas Cao Femea Grande 10
        animaisIniciais == []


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
            realizarAdocao 1 1 animaisIniciais
                adotantesIniciais adocoesIniciais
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
    == Left IdadeInvalida


testeAdicionarAnimalIdDuplicado :: Bool
testeAdicionarAnimalIdDuplicado =
    adicionarAnimal animalDuplicado animaisIniciais
    == Left IdDuplicado
  where
    animalDuplicado =
        Animal 1 Cao Macho "Rex" Grande 3 False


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


-- Testes de gestao de animais

correuBem :: (b -> Bool) -> Either ErroDominio b -> Bool
correuBem = either (const False)


testeAdicionarAnimalValido :: Bool
testeAdicionarAnimalValido =
    correuBem (\l -> length l == 11 && animalExiste 11 l)
              (adicionarAnimal animalNovo animaisIniciais)


testeAdicionarListaVazia :: Bool
testeAdicionarListaVazia =
    adicionarAnimal animalNovo [] == Right [animalNovo]


testeAdicionarNomeVazio :: Bool
testeAdicionarNomeVazio =
    adicionarAnimal animalNovo { nome = "" } animaisIniciais
    == Left NomeVazio


testeAdicionarIdInvalido :: Bool
testeAdicionarIdInvalido =
    adicionarAnimal animalNovo { idAnimal = 0 } animaisIniciais
    == Left IdInvalido


testeProximoId :: Bool
testeProximoId =
    proximoIdAnimal animaisIniciais == 11 &&
    proximoIdAnimal [] == 1


testeRemoverAnimal :: Bool
testeRemoverAnimal =
    correuBem (\l -> length l == 9 && not (animalExiste 1 l))
              (removerAnimal 1 animaisIniciais)


testeRemoverUnicoAnimal :: Bool
testeRemoverUnicoAnimal =
    removerAnimal 11 [animalNovo] == Right []


testeRemoverAnimalAdotado :: Bool
testeRemoverAnimalAdotado =
    removerAnimal 2 animaisIniciais == Left AnimalJaAdotado


testeRemoverAnimalInexistente :: Bool
testeRemoverAnimalInexistente =
    removerAnimal 99 animaisIniciais == Left AnimalInexistente &&
    removerAnimal 1 [] == Left AnimalInexistente


testeAtualizarIdade :: Bool
testeAtualizarIdade =
    correuBem (any (\a -> idAnimal a == 3 && idade a == 3))
              (atualizarIdade 3 3 animaisIniciais)


testeAtualizarPorte :: Bool
testeAtualizarPorte =
    correuBem (any (\a -> idAnimal a == 8 && porte a == Grande))
              (atualizarPorte 8 Grande animaisIniciais)


testeAtualizarIdadeInvalida :: Bool
testeAtualizarIdadeInvalida =
    atualizarIdade 3 (-2) animaisIniciais == Left IdadeInvalida


testeAtualizarAnimalInexistente :: Bool
testeAtualizarAnimalInexistente =
    atualizarNome 99 "Rex" animaisIniciais == Left AnimalInexistente


testeAtualizarIdAlterado :: Bool
testeAtualizarIdAlterado =
    atualizarAnimal 3 (\a -> a { idAnimal = 50 }) animaisIniciais
    == Left IdAlterado


-- Testes de composicao e estatisticas

testeNomesDisponiveis :: Bool
testeNomesDisponiveis =
    nomesDisponiveis animaisIniciais
    == ["Jack", "Max", "Donatello", "Pipoca", "Fifi", "Patuda"]


testeNomesAdotadosPor :: Bool
testeNomesAdotadosPor =
    nomesAdotadosPor 3 adocoesIniciais animaisIniciais
        == ["Pompom", "Miona"] &&
    nomesAdotadosPor 2 adocoesIniciais animaisIniciais
        == []


testeContarPor :: Bool
testeContarPor =
    lookup Cao (contarPorEspecie animaisIniciais) == Just 4 &&
    lookup Pequeno (contarPorPorte animaisIniciais) == Just 5 &&
    lookup Femea (contarPorSexo animaisIniciais) == Just 5 &&
    contarPorEspecie [] == []


testeAdotanteComMaisAdocoes :: Bool
testeAdotanteComMaisAdocoes =
    fmap nomeAdotante
        (adotanteComMaisAdocoes adotantesIniciais adocoesIniciais)
        == Just "Mariana" &&
    adotanteComMaisAdocoes [] adocoesIniciais == Nothing


-- Agrupamento dos testes de gestao de animais

testesGestaoAnimais :: Bool
testesGestaoAnimais =
    testeAdicionarAnimalValido &&
    testeAdicionarListaVazia &&
    testeAdicionarNomeVazio &&
    testeAdicionarIdInvalido &&
    testeProximoId &&
    testeRemoverAnimal &&
    testeRemoverUnicoAnimal &&
    testeRemoverAnimalAdotado &&
    testeRemoverAnimalInexistente &&
    testeAtualizarIdade &&
    testeAtualizarPorte &&
    testeAtualizarIdadeInvalida &&
    testeAtualizarAnimalInexistente &&
    testeAtualizarIdAlterado


-- Agrupamento dos testes de composicao e estatisticas

testesEstatisticas :: Bool
testesEstatisticas =
    testeNomesDisponiveis &&
    testeNomesAdotadosPor &&
    testeContarPor &&
    testeAdotanteComMaisAdocoes


-- Teste do ciclo completo de adocao

testeCicloAdocao :: Bool
testeCicloAdocao =
    case ( adicionarAnimal animalNovo animaisIniciais
         , adicionarAdotante adotanteNovo adotantesIniciais
         ) of

        (Right animais, Just clientes) ->

            let animalId = idAnimal animalNovo
                clienteId = idAdotante adotanteNovo

                (adotados, atualizados, historico) =
                    realizarAdocao animalId clienteId
                        animais clientes adocoesIniciais

            in nomesAdotadosPor clienteId historico adotados
                   == [nome animalNovo] &&
               not (estaDisponivel animalId adotados) &&
               totalDeAdocoes atualizados
                   == totalDeAdocoes clientes + 1 &&
               cancelarAdocao animalId clienteId
                   adotados atualizados historico
                   == Just (animais, clientes, adocoesIniciais)

        _ -> False


-- Testes de adotantes e cancelamento

casosAdotantesECancelamento :: [(String, Bool)]
casosAdotantesECancelamento =
    [ ("Normal: atualizar telefone",
        atualizarTelefone cliente "912000001" [adotanteNovo]
        == Just [adotanteNovo { telefone = "912000001" }])

    , ("Limite: registar o primeiro adotante",
        adicionarAdotante adotanteNovo []
        == Just [adotanteNovo])

    , ("Limite: remover o unico adotante sem adocoes",
        removerAdotante cliente [adotanteNovo] == Just [])

    , ("Erro: telefone invalido",
        adicionarAdotante adotanteInvalido [] == Nothing)

    , ("Erro: ID de adotante repetido",
        adicionarAdotante adotanteNovo [adotanteNovo] == Nothing)

    , ("Erro: remover adotante com adocoes",
        removerAdotante 1 adotantesIniciais == Nothing)

    , ("Erro: cancelar pelo adotante errado",
        cancelarAdocao 2 3 animaisIniciais
            adotantesIniciais adocoesIniciais == Nothing)
    ]
  where
    cliente = idAdotante adotanteNovo


-- ==========================================
-- TESTES DA TERCEIRA FASE
-- ==========================================


-- Estado inicial utilizado nos testes

estadoTeste :: Estado
estadoTeste =
    (animaisIniciais, adotantesIniciais, adocoesIniciais)


-- ==========================================
-- Testes de validacao do estado
-- ==========================================


testeEstadoValido :: Bool
testeEstadoValido =
    validarEstado estadoTeste == Right estadoTeste


testeEstadoVazio :: Bool
testeEstadoVazio =
    validarEstado ([], [], []) == Right ([], [], [])


testeEstadoAnimalDuplicado :: Bool
testeEstadoAnimalDuplicado =
    validarEstado
        ( animaisIniciais ++ animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        ) == Left IdDuplicado


testeEstadoAdotanteDuplicado :: Bool
testeEstadoAdotanteDuplicado =
    validarEstado
        ( animaisIniciais
        , adotantesIniciais ++ adotantesIniciais
        , adocoesIniciais
        ) == Left IdDuplicado


testeEstadoAnimalInvalido :: Bool
testeEstadoAnimalInvalido =
    validarEstado
        ( animalInvalido : animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        ) == Left IdadeInvalida


testeReferenciaAnimalInexistente :: Bool
testeReferenciaAnimalInexistente =
    validarEstado
        ( animaisIniciais
        , adotantesIniciais
        , Adocao 999 1 : adocoesIniciais
        ) == Left AnimalInexistente


testeReferenciaAdotanteInexistente :: Bool
testeReferenciaAdotanteInexistente =
    validarEstado
        ( animaisIniciais
        , adotantesIniciais
        , Adocao 1 999 : adocoesIniciais
        ) == Left AdotanteInexistente


testeAdocaoDuplicada :: Bool
testeAdocaoDuplicada =
    validarEstado
        ( animaisIniciais
        , adotantesIniciais
        , Adocao 2 1 : adocoesIniciais
        ) == Left AdocaoDuplicada


testeEstadoAdocaoInconsistente :: Bool
testeEstadoAdocaoInconsistente =
    validarEstado
        ( marcarComoAdotado 1 animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        ) == Left EstadoAdocaoInvalido


testeContadorInconsistente :: Bool
testeContadorInconsistente =
    validarEstado
        ( animaisIniciais
        , adicionarAdocoes 1 1 adotantesIniciais
        , adocoesIniciais
        ) == Left ContadorAdocoesInconsistente


-- Agrupamento dos testes de validacao

casosValidacao :: [(String, Bool)]
casosValidacao =
    [ ("Estado valido", testeEstadoValido)
    , ("Estado vazio", testeEstadoVazio)
    , ("Animal duplicado", testeEstadoAnimalDuplicado)
    , ("Adotante duplicado", testeEstadoAdotanteDuplicado)
    , ("Animal invalido", testeEstadoAnimalInvalido)
    , ("Referencia a animal inexistente",
       testeReferenciaAnimalInexistente)
    , ("Referencia a adotante inexistente",
       testeReferenciaAdotanteInexistente)
    , ("Adocao duplicada", testeAdocaoDuplicada)
    , ("Estado de adocao inconsistente",
       testeEstadoAdocaoInconsistente)
    , ("Contador inconsistente", testeContadorInconsistente)
    ]


-- ==========================================
-- Testes de Parsing
-- ==========================================


testeSepararCampos :: Bool
testeSepararCampos =
    separarCampos "1;Cao;Jack" == ["1", "Cao", "Jack"]


testeSepararCamposVazios :: Bool
testeSepararCamposVazios =
    separarCampos "1;;Jack;" == ["1", "", "Jack", ""]


testeParseAnimalValido :: Bool
testeParseAnimalValido =
    parseAnimal "animais.txt" 1
        "1;Cao;Macho;Jack;Medio;5;False"
    == Right (Animal 1 Cao Macho "Jack" Medio 5 False)


testeParseEspecieInvalida :: Bool
testeParseEspecieInvalida =
    parseAnimal "animais.txt" 1
        "1;Elefante;Macho;Jack;Medio;5;False"
    == Left (ErroParsing "animais.txt" 1
             "Valor invalido no campo especie")


testeParseIdadeInvalida :: Bool
testeParseIdadeInvalida =
    parseAnimal "animais.txt" 1
        "1;Cao;Macho;Jack;Medio;-5;False"
    == Left (ErroParsing "animais.txt" 1
             (mensagemErro IdadeInvalida))


testeParseIdadeTexto :: Bool
testeParseIdadeTexto =
    parseAnimal "animais.txt" 1
        "1;Cao;Macho;Jack;Medio;abc;False"
    == Left (ErroParsing "animais.txt" 1
             "Valor invalido no campo idade")


testeParseCamposIncorretos :: Bool
testeParseCamposIncorretos =
    parseAnimal "animais.txt" 1 "1;Cao;Jack"
    == Left (ErroParsing "animais.txt" 1
             "O animal deve possuir 7 campos")


testeParseAdotanteValido :: Bool
testeParseAdotanteValido =
    parseAdotante "adotantes.txt" 1
        "1;Mariana;912345678;2"
    == Right (Adotante 1 "Mariana" "912345678" 2)


testeParseTelefoneInvalido :: Bool
testeParseTelefoneInvalido =
    parseAdotante "adotantes.txt" 1
        "1;Mariana;abc;2"
    == Left (ErroParsing "adotantes.txt" 1
             (mensagemErro TelefoneInvalido))


testeParseAdocaoValida :: Bool
testeParseAdocaoValida =
    parseAdocao "adocoes.txt" 1 "2;1"
    == Right (Adocao 2 1)


testeParseAdocaoInvalida :: Bool
testeParseAdocaoInvalida =
    parseAdocao "adocoes.txt" 1 "-2;1"
    == Left (ErroParsing "adocoes.txt" 1
             "Os IDs devem ser positivos")


testeParseFicheiroVazio :: Bool
testeParseFicheiroVazio =
    parseAnimais "animais.txt" "" == Right [] &&
    parseAdotantes "adotantes.txt" "" == Right [] &&
    parseAdocoes "adocoes.txt" "" == Right []


testeParseNumeroLinha :: Bool
testeParseNumeroLinha =
    parseAdocoes "adocoes.txt" "2;1\n10;1\n5"
    == Left (ErroParsing "adocoes.txt" 3
             "A adocao deve possuir 2 campos")


-- Testes de serializacao

testeSerializarAnimal :: Bool
testeSerializarAnimal =
    serializarAnimal
        (Animal 1 Cao Macho "Jack" Medio 5 False)
    == "1;Cao;Macho;Jack;Medio;5;False"


testeSerializarAnimais :: Bool
testeSerializarAnimais =
    parseAnimais "animais.txt"
        (serializarAnimais animaisIniciais)
    == Right animaisIniciais


testeSerializarAdotantes :: Bool
testeSerializarAdotantes =
    parseAdotantes "adotantes.txt"
        (serializarAdotantes adotantesIniciais)
    == Right adotantesIniciais


testeSerializarAdocoes :: Bool
testeSerializarAdocoes =
    parseAdocoes "adocoes.txt"
        (serializarAdocoes adocoesIniciais)
    == Right adocoesIniciais


testeParseEstadoCompleto :: Bool
testeParseEstadoCompleto =
    parseEstado
        ("animais.txt", textoA)
        ("adotantes.txt", textoAd)
        ("adocoes.txt", textoAdoc)
    == Right estadoTeste
  where
    (textoA, textoAd, textoAdoc) =
        serializarEstado estadoTeste

testeParseLinhasEmBranco :: Bool
testeParseLinhasEmBranco =
    parseAdocoes "adocoes.txt" "2;1\n\n10;1\n\n"
    == Right [Adocao 2 1, Adocao 10 1]

testeParseLinhaErroComBrancos :: Bool
testeParseLinhaErroComBrancos =
    parseAdocoes "adocoes.txt" "2;1\n\n5"
    == Left (ErroParsing "adocoes.txt" 3 "A adocao deve possuir 2 campos")


-- Agrupamento dos testes de parsing

casosParsing :: [(String, Bool)]
casosParsing =
    [ ("Separar campos", testeSepararCampos)
    , ("Separar campos vazios", testeSepararCamposVazios)
    , ("Parsing de animal valido", testeParseAnimalValido)
    , ("Especie invalida", testeParseEspecieInvalida)
    , ("Idade negativa", testeParseIdadeInvalida)
    , ("Idade em texto", testeParseIdadeTexto)
    , ("Campos incorretos", testeParseCamposIncorretos)
    , ("Parsing de adotante valido", testeParseAdotanteValido)
    , ("Telefone invalido", testeParseTelefoneInvalido)
    , ("Parsing de adocao valida", testeParseAdocaoValida)
    , ("Adocao invalida", testeParseAdocaoInvalida)
    , ("Ficheiro vazio", testeParseFicheiroVazio)
    , ("Identificacao da linha do erro", testeParseNumeroLinha)
    , ("Serializar animal", testeSerializarAnimal)
    , ("Serializar animais", testeSerializarAnimais)
    , ("Serializar adotantes", testeSerializarAdotantes)
    , ("Serializar adocoes", testeSerializarAdocoes)
    , ("Parsing do estado completo", testeParseEstadoCompleto)
    , ("Linhas em branco ignoradas", testeParseLinhasEmBranco)
    , ("Linha do erro com linhas em branco", testeParseLinhaErroComBrancos)
    ]


-- ==========================================
-- Testes de Persistencia
-- ==========================================


-- Criar uma pasta temporaria exclusiva para os testes

criarPastaTeste :: IO FilePath
criarPastaTeste = do

    pastaTemporaria <- getTemporaryDirectory

    (caminho, ficheiro) <-
        openTempFile pastaTemporaria "pf-teste"

    hClose ficheiro

    removeFile caminho

    createDirectory caminho

    return caminho


-- Executar testes sem alterar os ficheiros reais

comPastaTeste :: IO a -> IO a
comPastaTeste acao =
    bracket criarPastaTeste removeDirectoryRecursive executar
  where
    executar pasta =
        withCurrentDirectory pasta acao


-- Teste de leitura de ficheiro inexistente

testeFicheiroInexistente :: IO Bool
testeFicheiroInexistente = do

    resultado <- lerFicheiro "inexistente.txt"

    return
        (resultado ==
         Left (FicheiroInexistente "inexistente.txt"))


-- Teste de escrita e leitura

testeEscritaLeitura :: IO Bool
testeEscritaLeitura = do

    escrita <- escreverFicheiro
               "teste.txt" "Teste de persistencia"

    leitura <- lerFicheiro "teste.txt"

    return
        (escrita == Right () &&
         leitura == Right "Teste de persistencia")


-- Teste de escrita num caminho invalido

testeErroEscrita :: IO Bool
testeErroEscrita = do

    resultado <- escreverFicheiro
                 "pasta_inexistente/teste.txt" "Teste"

    return
        (resultado ==
         Left (ErroEscrita "pasta_inexistente/teste.txt"))


-- Teste de validacao do formato

testeFormatoValido :: Bool
testeFormatoValido =
    validarFormato estadoTeste == Right estadoTeste


-- Teste de nome com separador invalido

testeFormatoInvalido :: Bool
testeFormatoInvalido =
    case validarFormato estadoInvalido of
        Left _  -> True
        Right _ -> False
  where
    animal = Animal 11 Cao Macho "Rex;Max" Grande 2 False

    estadoInvalido =
        ( animal : animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        )


-- Teste de escrita de um estado invalido

testeGuardarEstadoInvalido :: IO Bool
testeGuardarEstadoInvalido = do

    resultado <- guardarEstado
        ( animaisIniciais ++ animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        )

    return (resultado == Left IdDuplicado)


-- Teste de guardar e carregar o estado completo

testeGuardarCarregarEstado :: IO Bool
testeGuardarCarregarEstado = do

    escrita <- guardarEstado estadoTeste

    leitura <- carregarEstado

    return
        (escrita == Right () &&
         leitura == Right estadoTeste)


-- Teste de persistencia de uma nova adocao

testePersistenciaAdocao :: IO Bool
testePersistenciaAdocao = do

    escrita <- guardarEstado novoEstado

    leitura <- carregarEstado

    return
        (novoEstado /= estadoTeste &&
         escrita == Right () &&
         leitura == Right novoEstado)

  where
    novoEstado =
        realizarAdocao 1 1 animaisIniciais
            adotantesIniciais adocoesIniciais


-- Teste de persistencia de um estado vazio

testePersistenciaEstadoVazio :: IO Bool
testePersistenciaEstadoVazio = do

    escrita <- guardarEstado ([], [], [])

    leitura <- carregarEstado

    return
        (escrita == Right () &&
         leitura == Right ([], [], []))


-- Teste de carregamento de dados corrompidos

testeCarregarDadosInvalidos :: IO Bool
testeCarregarDadosInvalidos = do

    escrita <- guardarEstado estadoTeste

    alteracao <- escreverFicheiro
                 ficheiroAdocoes "dados invalidos"

    leitura <- carregarEstado

    return
        (escrita == Right () &&
         alteracao == Right () &&
         leitura ==
            Left (ErroParsing ficheiroAdocoes 1
                  "A adocao deve possuir 2 campos"))


-- Teste de preservacao dos dados perante estado invalido

testePreservarEstado :: IO Bool
testePreservarEstado = do

    escrita <- guardarEstado estadoTeste

    invalido <- guardarEstado
        ( animaisIniciais ++ animaisIniciais
        , adotantesIniciais
        , adocoesIniciais
        )

    leitura <- carregarEstado

    return
        (escrita == Right () &&
         invalido == Left IdDuplicado &&
         leitura == Right estadoTeste)

-- Teste de carregamento sem a pasta de dados

testeCarregarSemDados :: IO Bool 
testeCarregarSemDados = do

    leitura <- carregarEstado

    return 
        (leitura == Left (FicheiroInexistente ficheiroAnimais))

-- Agrupamento dos testes de persistencia

casosPersistencia :: IO [(String, Bool)]
casosPersistencia = do

    inexistente <- comPastaTeste testeFicheiroInexistente

    escritaLeitura <- comPastaTeste testeEscritaLeitura

    erroEscrita <- comPastaTeste testeErroEscrita

    estadoInvalido <- comPastaTeste testeGuardarEstadoInvalido

    estadoCompleto <- comPastaTeste testeGuardarCarregarEstado

    adocao <- comPastaTeste testePersistenciaAdocao

    vazio <- comPastaTeste testePersistenciaEstadoVazio

    dadosInvalidos <- comPastaTeste testeCarregarDadosInvalidos

    preservar <- comPastaTeste testePreservarEstado

    semDados <- comPastaTeste testeCarregarSemDados

    return
        [ ("Ficheiro inexistente", inexistente)
        , ("Escrita e leitura", escritaLeitura)
        , ("Erro de escrita", erroEscrita)
        , ("Formato valido", testeFormatoValido)
        , ("Formato invalido", testeFormatoInvalido)
        , ("Guardar estado invalido", estadoInvalido)
        , ("Guardar e carregar estado", estadoCompleto)
        , ("Persistencia de adocao", adocao)
        , ("Persistencia de estado vazio", vazio)
        , ("Carregar dados invalidos", dadosInvalidos)
        , ("Preservar estado anterior", preservar)
        , ("Carregar sem a pasta de dados", semDados)
        ]


-- ==========================================
-- Casos adicionais (gestao e cancelamento)
-- ==========================================


casosAdicionais :: [(String, Bool)]
casosAdicionais =
    [ ("Atualizar nome de um animal",
        correuBem (any (\a -> idAnimal a == 1 && nome a == "Jacky"))
                  (atualizarNome 1 "Jacky" animaisIniciais))

    , ("Atualizar nome para vazio",
        atualizarNome 1 "" animaisIniciais == Left NomeVazio)

    , ("Marcar adotado e depois disponivel",
        marcarComoDisponivel 1 (marcarComoAdotado 1 animaisIniciais)
        == animaisIniciais)

    , ("Adocao com adotante inexistente nao altera nada",
        realizarAdocao 1 99 animaisIniciais
            adotantesIniciais adocoesIniciais
        == estadoTeste)

    , ("Adotante com nome vazio",
        adicionarAdotante adotanteNovo { nomeAdotante = "" } []
        == Nothing)

    , ("Remover adotante inexistente",
        removerAdotante 99 adotantesIniciais == Nothing)

    , ("Atualizar telefone invalido",
        atualizarTelefone 1 "123" adotantesIniciais == Nothing)

    , ("Atualizar nome de adotante",
        fmap (map nomeAdotante)
            (atualizarNomeAdotante 2 "Joaquim Silva" adotantesIniciais)
        == Just ["Mariana", "Joaquim Silva", "Ana"])

    , ("Cancelar adocao que nao existe",
        cancelarAdocao 1 2 animaisIniciais
            adotantesIniciais adocoesIniciais == Nothing)

    , ("Cancelar com animal inexistente",
        cancelarAdocao 99 1 animaisIniciais
            adotantesIniciais adocoesIniciais == Nothing)
    
    , ("Proximo ID de adotante", 
        proximoIdAdotante adotantesIniciais == 4 &&
        proximoIdAdotante [] == 1)

    , ("Novo adotante comeca com 0 adocoes e conta a primeira",
        case adicionarAdotante
                (Adotante (proximoIdAdotante adotantesIniciais)
                          "Carlos" "945678901" 0)
                adotantesIniciais of
            Just novos ->
                let (_, depois, _) = 
                        realizarAdocao 1 4 animaisIniciais
                            novos adocoesIniciais
                in fmap numeroAdocoes (encontrarAdotante 4 novos)
                       == Just 0 &&
                   fmap numeroAdocoes (encontrarAdotante 4 depois)
                       == Just 1
            Nothing -> False)
    ]


-- ==========================================
-- Execucao dos testes da terceira fase
-- ==========================================


mostrarResultadoTeste :: (String, Bool) -> IO ()
mostrarResultadoTeste (descricao, resultado) =
    putStrLn (descricao ++ ": " ++ show resultado)


executarTestesFase3 :: IO Bool
executarTestesFase3 = do

    putStrLn ""
    putStrLn "----- Validacao do Estado -----"

    mapM_ mostrarResultadoTeste casosValidacao

    putStrLn ""
    putStrLn "----- Testes de Parsing -----"

    mapM_ mostrarResultadoTeste casosParsing

    putStrLn ""
    putStrLn "----- Casos Adicionais -----"

    mapM_ mostrarResultadoTeste casosAdicionais

    putStrLn ""
    putStrLn "----- Testes de Persistencia -----"

    persistencia <- casosPersistencia

    mapM_ mostrarResultadoTeste persistencia

    let resultados =
            casosValidacao ++ casosParsing ++ casosAdicionais ++ persistencia

    let total = length resultados

    let aprovados = length (filter snd resultados)

    putStrLn ""

    putStrLn ("Testes da fase 3: " ++
              show aprovados ++ "/" ++ show total)

    return (all snd resultados)


-- ==========================================
-- Execucao de todos os testes
-- ==========================================


main :: IO ()
main = do

    putStrLn "========================================"
    putStrLn "   EXECUTANDO TESTES (CABAL)   "
    putStrLn "========================================"

    putStrLn $ "Testes de Model / Dados: " ++ show testesModel
    putStrLn $ "Testes de Regras Domain: " ++ show testesDomain
    putStrLn $ "Teste Realizar Adocao: " ++ show testeRealizarAdocao
    putStrLn $ "Registo, adocao e cancelamento: " ++ show testeCicloAdocao

    mapM_ mostrarResultadoTeste casosAdotantesECancelamento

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

    putStrLn ""
    putStrLn "----- Gestao de Animais -----"

    putStrLn $ "Adicionar animal valido: " ++ show testeAdicionarAnimalValido
    putStrLn $ "Adicionar a lista vazia: " ++ show testeAdicionarListaVazia
    putStrLn $ "Adicionar com nome vazio: " ++ show testeAdicionarNomeVazio
    putStrLn $ "Adicionar com ID invalido: " ++ show testeAdicionarIdInvalido
    putStrLn $ "Proximo ID livre: " ++ show testeProximoId
    putStrLn $ "Remover animal: " ++ show testeRemoverAnimal
    putStrLn $ "Remover o unico animal: " ++ show testeRemoverUnicoAnimal
    putStrLn $ "Remover animal adotado: " ++ show testeRemoverAnimalAdotado
    putStrLn $ "Remover animal inexistente: " ++ show testeRemoverAnimalInexistente
    putStrLn $ "Atualizar idade: " ++ show testeAtualizarIdade
    putStrLn $ "Atualizar porte: " ++ show testeAtualizarPorte
    putStrLn $ "Atualizar com idade invalida: " ++ show testeAtualizarIdadeInvalida
    putStrLn $ "Atualizar animal inexistente: " ++ show testeAtualizarAnimalInexistente
    putStrLn $ "Atualizar alterando o ID: " ++ show testeAtualizarIdAlterado

    putStrLn ""
    putStrLn "----- Composicao e Estatisticas -----"

    putStrLn $ "Nomes disponiveis: " ++ show testeNomesDisponiveis
    putStrLn $ "Nomes adotados por cliente: " ++ show testeNomesAdotadosPor
    putStrLn $ "Contagens por especie/porte/sexo: " ++ show testeContarPor
    putStrLn $ "Adotante com mais adocoes: " ++ show testeAdotanteComMaisAdocoes

    -- Executar os testes da terceira fase

    testesFase3 <- executarTestesFase3

    putStrLn "========================================"

    if testesModel &&
       testesDomain &&
       testeRealizarAdocao &&
       testeCicloAdocao &&
       all snd casosAdotantesECancelamento &&
       testesPesquisa &&
       testesDisponibilidade &&
       testesFolds &&
       testesGestaoAnimais &&
       testesEstatisticas &&
       testesErros &&
       testesFase3

        then putStrLn "  RESULTADO: TODOS OS TESTES PASSARAM!  "

        else do
            putStrLn "  RESULTADO: EXISTEM TESTES A FALHAR!  "
            exitFailure

    putStrLn "========================================"