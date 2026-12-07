module Aplicacao where

import Dados
import Domain
import Model

estadoInicial :: Estado
estadoInicial = (animaisIniciais, adotantesIniciais, adocoesIniciais)

estadoDepoisDaAdocao :: Estado -> Estado
estadoDepoisDaAdocao (animais, adotantes, adocoes) =
    realizarAdocao 1 1 animais adotantes adocoes

estadoComSimbaECarlos :: Estado -> Either ErroDominio Estado
estadoComSimbaECarlos (animais, adotantes, adocoes) =
    case adicionarAnimal animalNovo animais of
        Left erro -> Left erro
        Right novosAnimais ->
            case adicionarAdotante adotanteNovo adotantes of
                Nothing -> Left AdotanteInexistente
                Just novosAdotantes ->
                    Right (realizarAdocao
                        (idAnimal animalNovo)
                        (idAdotante adotanteNovo)
                        novosAnimais
                        novosAdotantes
                        adocoes)

estadoDepoisDeCancelarSimba :: Estado -> Maybe Estado
estadoDepoisDeCancelarSimba (animais, adotantes, adocoes) =
    cancelarAdocao
        (idAnimal animalNovo)
        (idAdotante adotanteNovo)
        animais
        adotantes
        adocoes
