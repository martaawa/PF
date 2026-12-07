# PF
🐾 SISTEMA DE GESTÃO DE ANIMAIS DOMÉSTICOS PARA ADOÇÃO 🐾

<img width="2048" height="2048" alt="image" src="https://github.com/user-attachments/assets/668861ef-a58e-4b15-9c0b-fb72d251e2bf" />

## Sobre o projeto

Este projeto foi desenvolvido para a **Unidade Curricular de Programação Funcional**, da Licenciatura em Engenharia Informática da Universidade de Trás-os-Montes e Alto Douro (UTAD).

Estamos a criar um sistema em Haskell para consultar animais disponíveis para adoção, registar a relação entre adotantes e animais e gerir todo o histórico de adoções efetuadas.

## Objetivos da 1.ª Fase

Nesta primeira etapa, o objetivo consistiu em modelar a estrutura de dados e implementar as operações funcionais essenciais:

- Definição dos tipos de dados para Animais, Adotantes e Adoções.
- Modularização do código em camadas (`Model`, `Domain` e `Dados`).
- Implementação de funções de pesquisa, consulta de disponibilidade e registo de adoções.
- Utilização de recursividade, pattern matching e guards.
- Implementação de funções puras.
- Suíte de testes unitários integrados com o **Cabal**.

## Objetivos da 2.ª Fase

Nesta segunda etapa, o objetivo consiste em desenvolver e melhorar a lógica funcional do sistema:

- Implementação de pesquisa e filtragem de animais por características.
- Verificação da disponibilidade dos animais.
- Utilização de funções de ordem superior (`map`, `filter`, `foldr` e `foldl`).
- Implementação de estatísticas de animais e adoções.
- Implementação de pipelines de transformação de dados.
- Utilização de `Maybe` para resultados opcionais e de `Either` para identificar a causa de um erro.
- Tratamento de situações de erro.
- Organização dos módulos e separação da lógica funcional do `IO`.
- Integração das funcionalidades desenvolvidas.
- Criação de testes das respetivas funções (casos normais, casos limite e situações de erro).
- Teste do funcionamento das funcionalidades em conjunto.

## Objetivos da 3.ª Fase

Nesta terceira etapa, o objetivo consiste em completar a aplicação e organizar a sua estrutura:

- Criação de uma aplicação completa, executável e fácil de demonstrar.
- Separação da entrada e saída (`IO`) da lógica funcional.
- Organização do código em módulos.
- Integração das funcionalidades das fases anteriores numa demonstração única.
- Manutenção das funções puras no núcleo da aplicação.

Nesta fase, a parte da Marta corresponde à aplicação, à apresentação dos resultados e à modularização do código. A leitura e escrita de ficheiros, o parsing, a validação e o tratamento de erros ficam separados desta parte.

## Ferramentas utilizadas

- **Haskell** (GHC 9.10+)
- **Cabal** (Gestor de pacotes e build tool)
- **Visual Studio Code**
- **Git / GitHub**

## Organização do projeto

```text
PF/
├── projeto.cabal
├── cabal.project
├── .gitignore
├── README.md
├── src/
│   ├── Model.hs
│   ├── Domain.hs
│   └── Dados.hs
├── app/
│   └── Main.hs
└── test/
    └── spec.hs
```

- **Model.hs**: contém os tipos de dados utilizados no sistema, nomeadamente `Animal`, `Adotante`, `Adocao`, `Especie`, `Sexo` e `Porte`.
- **Dados.hs**: contém as listas iniciais de animais, adotantes e adoções, bem como dados adicionais para testar as funcionalidades.
- **Domain.hs**: contém as funções responsáveis pela lógica funcional do sistema, incluindo pesquisas, filtragem, disponibilidade, gestão de animais, adoções, estatísticas e tratamento de erros.
- **Main.hs**: permite experimentar o sistema no terminal e apresentar os resultados das funcionalidades desenvolvidas.
- **spec.hs**: contém os testes das funcionalidades implementadas, incluindo casos normais, casos limite, situações de erro e testes de integração.

Esta organização permite separar os tipos de dados, os dados iniciais, a lógica funcional, as operações de entrada e saída e os testes.

## Dados dos animais

Criámos o tipo `Animal` com `data` e records. Os records permitem dar um nome a cada campo.

Cada animal tem:

- ID
- Espécie
- Sexo
- Nome
- Porte
- Idade
- Estado de adoção

Foram definidos tipos próprios para representar algumas características dos animais:

- `Especie`: `Cao`, `Gato`, `Tartaruga`, `Coelho` e `Passaro`.
- `Sexo`: `Macho` e `Femea`.
- `Porte`: `Pequeno`, `Medio` e `Grande`.

A utilização destes tipos permite evitar valores inválidos na representação destas características.

O estado de adoção é um valor `Bool`:

- `True`: o animal já foi adotado.
- `False`: o animal ainda está disponível.

A lista inicial utilizada nos testes tem **10 animais**, dos quais 6 estão disponíveis e 4 estão adotados.

Também definimos `ListaDeAnimais` com `type`, para dar um nome mais simples ao tipo `[Animal]`.

## Dados dos adotantes

Criámos o tipo `Adotante` com `data` e records.

Cada adotante tem:

- Número de cliente (`idAdotante`).
- Nome (`nomeAdotante`).
- Número de telefone (`telefone`).
- Número de adoções (`numeroAdocoes`).

A lista inicial utilizada nos testes tem **3 adotantes**.

Definimos também `ListaDeAdotantes` com `type`, para representar uma lista de adotantes.

## Dados de adoções

Criámos o tipo `Adocao` com `data` e records para representar a ligação entre um animal e o respetivo adotante.

Cada registo de adoção tem:

- `adocaoAnimalId`: ID do animal que foi adotado.
- `adocaoAdotanteId`: ID do cliente que efetuou a adoção.

Definimos `ListaDeAdocoes` com `type`, para representar o tipo `[Adocao]`.

A lista inicial utilizada nos testes contém **4 registos de adoção**.

Nos três tipos (`Animal`, `Adotante` e `Adocao`) utilizámos `deriving (Show, Eq)`. Isto permite comparar os dados com `==` e apresentá-los no terminal.

Com o tipo `Adocao`, mantemos o registo explícito de qual cliente adotou qual animal, associando as duas entidades do sistema.

Também foi definido o tipo `Estado`, que representa um tuplo constituído pelas listas de animais, adotantes e adoções.

## Funcionalidades implementadas

### 1. Listar animais

Os animais podem ser apresentados no terminal através da função `print`, no módulo `Main`.

A apresentação dos dados encontra-se separada da lógica funcional do sistema.

### 2. Listar adotantes

Os adotantes registados podem ser apresentados no terminal através da função `print`.

A lista inicial de adotantes encontra-se definida no módulo `Dados`.

### 3. Procurar animais e clientes

As funções `animalExiste` e `clienteExiste` verificam se um animal ou cliente existe na respetiva lista.

Recebem o identificador e devolvem `True` se o encontrarem ou `False` se não o encontrarem.

Estas funções utilizam recursividade, pattern matching e guards.

### 4. Verificar o estado de adoção

A função `estaAdotado` verifica se um animal já foi adotado.

Devolve `True` se estiver adotado e `False` se estiver disponível ou se o identificador não existir.

### 5. Consultar animais disponíveis e adotados

A função `obterAnimaisDisponiveis` devolve uma lista com os animais que ainda não foram adotados, utilizando a função de ordem superior `filter`.

A função `obterAnimaisAdotados` devolve uma lista com os animais que já foram adotados, utilizando recursividade e guards.

Os resultados destas funções são apresentados no terminal através do módulo `Main`.

### 6. Atualizar o número de adoções

A função `adicionarAdocoes` aumenta o número de adoções de um cliente.

Utiliza a função de ordem superior `map` para atualizar o adotante correspondente, mantendo os restantes adotantes inalterados.

Se a quantidade indicada for igual ou inferior a zero, ou se o cliente não existir, a lista fica igual.

### 7. Marcar um animal como adotado

A função `marcarComoAdotado` coloca o estado de adoção de um animal a `True`.

Utiliza `map` para percorrer a lista e atualizar o animal correspondente ao identificador recebido.

Devolve uma nova lista com essa alteração, mantendo os dados dos restantes animais.

### 8. Realizar uma adoção

A função `realizarAdocao` verifica se o animal e o cliente existem e se o animal ainda está disponível.

Se a adoção for válida:

- O animal passa a estar adotado.
- O número de adoções do cliente aumenta em uma unidade.
- É criado um novo registo `Adocao`, associando o ID do animal ao ID do cliente.

A função devolve o tuplo com as três listas atualizadas (`novosAnimais`, `novosAdotantes`, `novasAdocoes`).

Se a adoção for inválida, devolve as listas sem alterações.

### 9. Calcular o total de adoções

A função `totalDeAdocoes` soma o número de adoções de todos os adotantes da lista, utilizando a função de ordem superior `foldr`.

```haskell
totalDeAdocoes :: ListaDeAdotantes -> Int
totalDeAdocoes = foldr (\ad total -> numeroAdocoes ad + total) 0
```

O valor inicial do acumulador é zero e, para cada adotante, é acrescentado o respetivo número de adoções.

Este total corresponde às adoções registadas nos contadores dos clientes. Para garantir a consistência dos dados, deverá corresponder ao número de registos de adoção existentes.

### 10. Procurar animais por nome ou espécie

As funções `procurarPorNome` e `procurarPorEspecie` devolvem uma lista com todos os animais que têm o nome ou a espécie indicados.

Utilizam a função de ordem superior `filter` e composição de funções.

Devolvem uma lista, e não um único animal, porque podem existir vários resultados.

Se não houver resultados, devolvem uma lista vazia.

### 11. Registar um novo animal

A função `adicionarAnimal` acrescenta um novo animal à lista.

Antes de adicionar o animal, verifica se:

- O identificador já existe.
- O identificador é positivo.
- O nome não está vazio.
- A idade não é negativa.

A função `proximoIdAnimal` permite calcular um novo identificador, utilizando `foldr` para encontrar o maior ID existente e somando uma unidade.

A função `adicionarAnimal` devolve `Right` com a nova lista quando a operação é válida ou `Left` com o erro correspondente.

A lista original não é alterada: quando a operação é válida, a função devolve uma nova lista com o animal acrescentado.

### 12. Consultar animais de um adotante

A função `animaisDeAdotante` recebe o ID de um cliente e a `ListaDeAdocoes`, devolvendo a lista com os IDs de todos os animais que foram adotados por esse cliente.

Utiliza recursividade, pattern matching e guards para percorrer os registos de adoção.

### 13. Pesquisa e filtragem de animais por características

Foram implementadas novas funções que permitem pesquisar animais de acordo com diferentes características:

- `procurarPorNome`: pesquisa animais pelo nome.
- `procurarPorEspecie`: pesquisa animais pela espécie.
- `procurarPorSexo`: pesquisa animais pelo sexo.
- `procurarPorPorte`: pesquisa animais pelo porte.
- `procurarPorIdade`: pesquisa animais pela idade.
- `procurarPorCaracteristicas`: pesquisa animais através de várias características em simultâneo.

As funções individuais utilizam `filter` para selecionar os animais que satisfazem a condição indicada.

Por exemplo:

```haskell
procurarPorSexo :: Sexo -> ListaDeAnimais -> ListaDeAnimais
procurarPorSexo procurado = filter ((== procurado) . sexo)
```

A função `procurarPorCaracteristicas` utiliza composição de funções para combinar vários filtros.

```haskell
procurarPorCaracteristicas :: Especie -> Sexo -> Porte -> Int -> ListaDeAnimais -> ListaDeAnimais
procurarPorCaracteristicas e s p i =
    procurarPorEspecie e .
    procurarPorSexo s .
    procurarPorPorte p .
    procurarPorIdade i
```

Por exemplo:

```haskell
procurarPorCaracteristicas Cao Femea Pequeno 4 animaisIniciais
```

Esta pesquisa devolve os cães do sexo feminino, de porte pequeno e com quatro anos de idade.

Caso não existam animais que satisfaçam todas as condições, a função devolve uma lista vazia.

### 14. Verificar a disponibilidade dos animais

Foi implementada a função `estaDisponivel`, que permite verificar se um determinado animal está disponível para adoção através do seu identificador.

```haskell
estaDisponivel :: Int -> ListaDeAnimais -> Bool
estaDisponivel procurado animais =
    animalExiste procurado animais &&
    not (estaAdotado procurado animais)
```

Esta função reutiliza as funções `animalExiste` e `estaAdotado`.

Devolve:

- `True` se o animal existir e ainda não tiver sido adotado.
- `False` se o animal já tiver sido adotado.
- `False` se o identificador não existir.
- `False` se a lista estiver vazia.

Foram também utilizadas as seguintes funções relacionadas com a disponibilidade:

- `obterAnimaisDisponiveis`: devolve os animais disponíveis.
- `obterAnimaisAdotados`: devolve os animais adotados.
- `nomesDisponiveis`: devolve os nomes dos animais disponíveis.
- `disponiveisDaEspecie`: devolve os animais disponíveis de determinada espécie.
- `quantosDisponiveis`: calcula o número de animais disponíveis.

A disponibilidade é atualizada após a realização de uma adoção.

### 15. Utilização de folds (foldr e foldl)

Foram utilizadas as funções de ordem superior `foldr` e `foldl` para percorrer e agregar os dados das listas.

O `foldr` realiza uma associação à direita, enquanto o `foldl` realiza uma associação à esquerda.

#### Utilização de foldr

O `foldr` é utilizado nas seguintes funções:

- `totalDeAdocoes`: calcula o número total de adoções dos adotantes.
- `proximoIdAnimal`: calcula o próximo identificador disponível.
- `totalAnimais`: conta o número total de animais.
- `totalAnimaisAdotados`: conta os animais adotados.
- `quantosDisponiveis`: conta os animais disponíveis.
- `contarPor`: agrupa e contabiliza animais por características.
- `adotanteComMaisAdocoes`: determina o adotante com mais adoções.

Por exemplo:

```haskell
totalAnimais :: ListaDeAnimais -> Int
totalAnimais = foldr contar 0
  where
    contar _ total = total + 1
```

O acumulador começa em zero e é incrementado por cada animal existente na lista.

#### Utilização de foldl

O `foldl` é utilizado nas seguintes funções:

- `somaIdades`: calcula a soma das idades dos animais.
- `idadeMaxima`: determina a maior idade.
- `idadeMinima`: determina a menor idade.

Por exemplo:

```haskell
somaIdades :: ListaDeAnimais -> Int
somaIdades = foldl somar 0
  where
    somar total a = total + idade a
```

O acumulador começa em zero e vai sendo atualizado com a idade de cada animal.

A utilização de folds permite realizar operações de agregação sem implementar explicitamente a recursividade em todas as funções.

### 16. Estatísticas de animais e adoções

Foram implementadas funções para calcular informações estatísticas sobre os animais e as adoções registadas.

| Função | Descrição |
|---|---|
| `totalAnimais` | Calcula o número total de animais. |
| `totalAnimaisAdotados` | Calcula o número de animais adotados. |
| `quantosDisponiveis` | Calcula o número de animais disponíveis. |
| `somaIdades` | Calcula a soma das idades. |
| `idadeMaxima` | Determina a maior idade. |
| `idadeMinima` | Determina a menor idade. |
| `mediaIdade` | Calcula a média das idades. |
| `taxaDeAdocao` | Calcula a percentagem de animais adotados. |
| `totalDeAdocoes` | Calcula o número total de adoções dos adotantes. |
| `contarPorEspecie` | Conta os animais por espécie. |
| `contarPorPorte` | Conta os animais por porte. |
| `contarPorSexo` | Conta os animais por sexo. |
| `numeroAdocoesDe` | Calcula o número de adoções de um cliente. |
| `adotanteComMaisAdocoes` | Determina o adotante com mais adoções. |

A função `mediaIdade` reutiliza as funções `somaIdades` e `totalAnimais`.

```haskell
mediaIdade :: ListaDeAnimais -> Maybe Double
mediaIdade [] = Nothing
mediaIdade animais =
    Just (fromIntegral (somaIdades animais) /
          fromIntegral (totalAnimais animais))
```

A função `taxaDeAdocao` reutiliza as funções `totalAnimaisAdotados` e `totalAnimais`.

```haskell
taxaDeAdocao :: ListaDeAnimais -> Maybe Double
taxaDeAdocao [] = Nothing
taxaDeAdocao animais =
    Just (100 * fromIntegral (totalAnimaisAdotados animais) /
          fromIntegral (totalAnimais animais))
```

A reutilização destas funções permite evitar a repetição de código.

Foi utilizado o tipo `Maybe` nas funções em que não existe um resultado válido quando a lista está vazia, nomeadamente:

- `idadeMaxima`
- `idadeMinima`
- `mediaIdade`
- `taxaDeAdocao`
- `adotanteComMaisAdocoes`

Nestes casos, as funções devolvem `Nothing` quando não existe um resultado e `Just` quando existe um resultado válido.

### 17. Pipelines de transformação de dados

Foram utilizadas funções de ordem superior e composição de funções para transformar e filtrar os dados.

As principais funções são:

- `nomesDisponiveis`: filtra os animais disponíveis e devolve os respetivos nomes.
- `disponiveisDaEspecie`: combina a pesquisa por espécie com a filtragem dos animais disponíveis.
- `nomesAdotadosPor`: devolve os nomes dos animais adotados por determinado cliente.
- `procurarPorCaracteristicas`: combina vários filtros de pesquisa.

Por exemplo:

```haskell
nomesDisponiveis :: ListaDeAnimais -> [String]
nomesDisponiveis = map nome . filter (not . adotado)
```

Primeiro, a função `filter` seleciona os animais disponíveis. Depois, a função `map` transforma a lista de animais numa lista de nomes.

Outro exemplo:

```haskell
disponiveisDaEspecie :: Especie -> ListaDeAnimais -> ListaDeAnimais
disponiveisDaEspecie e =
    obterAnimaisDisponiveis . procurarPorEspecie e
```

A utilização de pipelines permite combinar operações simples para realizar operações mais complexas.

### 18. Tratamento de erros

Na gestão de animais, usamos `Either ErroDominio`: `Right` contém o resultado e `Left` identifica a causa da falha. Por exemplo, procurar um ID inexistente devolve `Left AnimalInexistente`; tentar remover um animal adotado devolve `Left AnimalJaAdotado`. A função `mensagemErro` traduz estes valores em texto para apresentação.

A função `validarAnimal` verifica se o identificador é positivo, se o nome não está vazio e se a idade não é negativa.

### 19. Remover e atualizar animais

Foram implementadas funções para remover e atualizar os dados dos animais:

- `removerAnimal`: remove um animal, desde que exista e ainda não tenha sido adotado.
- `atualizarAnimal`: permite aplicar uma alteração a um animal existente.
- `atualizarNome`: altera o nome de um animal.
- `atualizarIdade`: altera a idade de um animal.
- `atualizarPorte`: altera o porte de um animal.

As funções de atualização verificam se o animal existe e se os novos dados são válidos. Quando a atualização falha, devolvem `Left` com o erro.

O identificador do animal não pode ser alterado através da função `atualizarAnimal`.

### 20. Gestão de adotantes

Foram implementadas funções para validar e gerir os adotantes:

- `validarAdotante`: verifica se o ID é positivo, se o nome não está vazio, se o telefone tem nove dígitos e se o número de adoções não é negativo.
- `adicionarAdotante`: adiciona um adotante, rejeitando IDs repetidos ou dados inválidos.
- `encontrarAdotante`: procura um adotante pelo seu ID.
- `removerAdotante`: remove um adotante que exista e ainda não tenha adoções.
- `atualizarAdotante`: atualiza os dados de um adotante sem permitir alterar o seu ID.
- `atualizarNomeAdotante`: atualiza o nome de um adotante.
- `atualizarTelefone`: atualiza o telefone, mantendo a validação dos dados.

Estas funções utilizam `Maybe`, devolvendo `Nothing` quando a operação não é válida.

### 21. Realização e cancelamento de adoções

A função `realizarAdocao` verifica se o animal e o adotante existem e se o animal está disponível. Quando a operação é válida, marca o animal como adotado, atualiza o contador do adotante e acrescenta um registo à lista de adoções.

A função `cancelarAdocao` desfaz uma adoção existente. Para isso, marca o animal como disponível, diminui o contador do adotante e remove o respetivo registo do histórico. Se a adoção não existir ou os dados forem inválidos, devolve `Nothing`.

### 22. Separação da lógica funcional do IO

A lógica funcional encontra-se no módulo `Domain`, onde são utilizadas funções puras para consultar, filtrar, atualizar e transformar os dados.

As operações de apresentação dos resultados encontram-se no módulo `Main`.

Foram criadas funções auxiliares para organizar a apresentação das funcionalidades:

- `mostrarPesquisas`: apresenta os resultados das pesquisas e filtragens.
- `mostrarDisponibilidade`: apresenta a disponibilidade dos animais.
- `mostrarFolds`: apresenta os resultados das estatísticas calculadas com folds.

Esta separação permite testar as funções do módulo `Domain` independentemente das operações de entrada e saída.

### 23. Integração das funcionalidades

As funcionalidades desenvolvidas foram integradas no módulo `Main`.

O programa apresenta:

1. Os animais inicialmente disponíveis.
2. Os adotantes registados.
3. A realização de uma adoção.
4. Os animais adotados por determinado cliente.
5. A pesquisa e filtragem de animais.
6. A verificação da disponibilidade dos animais.
7. As estatísticas calculadas através de folds.
8. O registo de Simba e de Carlos, a adoção e o respetivo cancelamento. O total de adoções passa de 5 para 6 e volta a 5; Simba fica novamente disponível.

Após a realização de uma adoção, as listas atualizadas são utilizadas nas restantes funcionalidades.

Desta forma, as pesquisas, a disponibilidade e as estatísticas podem refletir as alterações efetuadas durante a execução do programa.

## Como executar

Nesta fase, a aplicação foi organizada em três partes simples:

- `Aplicacao.hs`: prepara os estados e os cenários da demonstração usando as funções puras.
- `Apresentacao.hs`: mostra os resultados no terminal e contém o `IO`.
- `Main.hs`: inicia a demonstração.

Na apresentação são usadas funções simples como `mostrarPesquisas`, `mostrarDisponibilidade` e `mostrarEstatisticas`.

Assim, a lógica funcional continua separada da apresentação.

Utilizamos o Cabal para compilar, executar e testar o projeto.

Na pasta principal `PF`, abrir o terminal.

### Compilar o projeto

```bash
cabal build
```

### Executar o programa

```bash
cabal run PF
```

O programa apresenta os dados iniciais, realiza uma adoção de exemplo e apresenta os resultados das pesquisas, da disponibilidade e das estatísticas.

### Utilizar o GHCi

Também podemos utilizar o GHCi para experimentar individualmente as funções do projeto.

```bash
cabal repl lib:PF
```

Por exemplo:

```haskell
import Model
import Dados
import Domain

procurarPorEspecie Cao animaisIniciais
estaDisponivel 1 animaisIniciais
totalAnimais animaisIniciais
mediaIdade animaisIniciais
```

Depois de alterar e guardar o código, podemos recarregá-lo com:

```haskell
:r
```

Para sair:

```haskell
:q
```

Nesta fase, as alterações não são guardadas em ficheiros. Quando executamos novamente o programa, voltamos a utilizar as listas iniciais.

## Testes

Os testes encontram-se no ficheiro `test/spec.hs` e são executados através do Cabal.

Foram desenvolvidos testes para verificar o funcionamento individual das funções, incluindo casos normais, casos limite, situações de erro e o funcionamento conjunto das funcionalidades.

Utilizamos **10 animais, 3 adotantes e 4 registos de adoção** nos testes, pois considerámos que listas reduzidas facilitam a verificação dos resultados.

### 1. Testes de Model, Dados e Domain

Estes testes verificam:

- A quantidade inicial de animais.
- A quantidade inicial de adotantes.
- A quantidade inicial de registos de adoção.
- A existência de animais e adotantes.
- O estado de adoção dos animais.
- A obtenção dos animais disponíveis.
- A consulta dos animais adotados por um cliente.
- A realização de uma adoção.

### 2. Testes de pesquisa e filtragem

Foram implementados 10 testes de pesquisa e filtragem:

- `testePesquisaNome`
- `testePesquisaEspecie`
- `testePesquisaSexo`
- `testePesquisaPorte`
- `testePesquisaIdade`
- `testePesquisaCaracteristicas`
- `testeDisponiveisDaEspecie`
- `testePesquisaListaVazia`
- `testePesquisaSemResultados`
- `testeCaracteristicasSemResultados`

Estes testes verificam se as funções devolvem corretamente os animais que satisfazem as condições indicadas.

Também verificam o comportamento perante listas vazias e pesquisas sem resultados.

### 3. Testes de disponibilidade dos animais

Foram implementados 8 testes de disponibilidade:

- `testeAnimalDisponivel`
- `testeAnimalIndisponivel`
- `testeAnimalInexistente`
- `testeDisponibilidadeListaVazia`
- `testeAnimaisDisponiveis`
- `testeAnimaisAdotados`
- `testeQuantidadeDisponiveis`
- `testeDisponibilidadeAposAdocao`

Estes testes verificam se a disponibilidade dos animais é determinada corretamente e se é atualizada após uma adoção.

### 4. Testes de folds

Foram implementados 9 testes relacionados com as funções que utilizam folds:

- `testeTotalAnimais`
- `testeTotalAnimaisAdotados`
- `testeSomaIdades`
- `testeIdadeMaxima`
- `testeIdadeMinima`
- `testeMediaIdade`
- `testeTaxaDeAdocao`
- `testeTotalDeAdocoes`
- `testeFoldsListaVazia`

Estes testes verificam os resultados das operações de agregação e o comportamento das funções perante listas vazias.

### 5. Testes de situações de erro

Foram acrescentados 4 testes para verificar o comportamento do sistema perante operações inválidas.

- `testeAdocaoAnimalJaAdotado`: verifica se as listas permanecem inalteradas quando se tenta adotar um animal que já foi adotado.
- `testeAdocaoIdInvalido`: verifica se as listas permanecem inalteradas quando se tenta adotar um animal com um identificador inexistente.
- `testeAdicionarAnimalInvalido`: verifica se a função devolve `Left IdadeInvalida` quando se tenta adicionar um animal com idade negativa.
- `testeAdicionarAnimalIdDuplicado`: verifica se a função devolve `Left IdDuplicado` quando se tenta adicionar um animal com um identificador que já existe.

Estes testes permitem verificar que o sistema rejeita operações inválidas sem alterar incorretamente os dados.

### 6. Testes de integração

Foram desenvolvidos testes que verificam o funcionamento conjunto de várias funções.

A função `testeRealizarAdocao` verifica se, após uma adoção:

- O animal passa a estar adotado.
- O número de adoções do cliente aumenta.
- É acrescentado um novo registo à lista de adoções.

A função `testeDisponibilidadeAposAdocao` verifica se, após uma adoção:

- O animal deixa de estar disponível.
- O número de animais disponíveis diminui.

O teste `testeCicloAdocao` verifica ainda que Simba aparece na consulta das adoções de Carlos, deixa de estar disponível e que o contador aumenta. Ao cancelar, as três listas ficam iguais às do momento imediatamente anterior à adoção.

Estes testes verificam a integração entre a gestão de adoções, a atualização dos dados e a disponibilidade dos animais.

A integração das pesquisas e das estatísticas com os dados atualizados também pode ser observada através da execução do módulo `Main`.

### 7. Casos normais, casos limite e situações de erro

Os testes encontram-se organizados de acordo com diferentes situações.

**Casos normais:**

- Pesquisar animais existentes.
- Pesquisar animais por várias características.
- Consultar animais disponíveis e adotados.
- Realizar uma adoção válida.
- Calcular estatísticas sobre os animais.
- Calcular o número de adoções.

**Casos limite:**

- Pesquisar numa lista vazia.
- Pesquisar características sem resultados.
- Verificar a disponibilidade numa lista vazia.
- Calcular estatísticas sobre listas vazias.
- Calcular o total de elementos de uma lista vazia.

**Situações de erro:**

- Consultar um animal inexistente.
- Tentar adotar um animal já adotado.
- Tentar realizar uma adoção com um identificador inexistente.
- Tentar adicionar um animal com idade negativa.
- Tentar adicionar um animal com um identificador duplicado.

### 8. Resultados esperados das estatísticas

Considerando os dados iniciais utilizados nos testes:

| Estatística | Antes da adoção | Depois da adoção |
|---|---:|---:|
| Total de animais | 10 | 10 |
| Animais disponíveis | 6 | 5 |
| Animais adotados | 4 | 5 |
| Soma das idades | 63 | 63 |
| Idade mínima | 1 | 1 |
| Idade máxima | 20 | 20 |
| Média das idades | 6,3 | 6,3 |
| Taxa de adoção | 40% | 50% |
| Total de adoções esperado | 4 | 5 |

A realização de uma adoção altera a disponibilidade dos animais e a taxa de adoção, mas não altera o número total de animais nem as respetivas idades.

### 9. Executar os testes

Na pasta principal do projeto, executar:

```bash
cabal test --test-show-details=direct
```

Os testes de gestão de adotantes e cancelamento incluem uma atualização válida de telefone (caso normal), o registo do primeiro adotante e a remoção do único adotante sem adoções (casos limite). Nos casos de erro, confirmam que um telefone inválido, um ID repetido, a remoção de um adotante com adoções e o cancelamento pelo adotante errado devolvem `Nothing`.

O ficheiro `spec.hs` apresenta atualmente **60 resultados de testes**, distribuídos pelos seguintes grupos:

| Grupo | Número de resultados |
|---|---:|
| Model, Dados, Domain e ciclo de adoção | 4 |
| Pesquisa e filtragem | 10 |
| Disponibilidade dos animais | 8 |
| Folds | 9 |
| Situações de erro | 4 |
| Gestão de animais | 14 |
| Composição e estatísticas | 4 |
| Gestão de adotantes e cancelamento | 7 |
| **Total** | **60** |

Cada resultado apresenta `True` quando a respetiva verificação é bem-sucedida ou `False` quando falha.

Foi utilizada a função `exitFailure` para informar o Cabal quando existem testes a falhar.

Quando todas as verificações forem bem-sucedidas, será apresentada a seguinte mensagem:

```text
RESULTADO: TODOS OS TESTES PASSARAM!
```

## Conceitos utilizados

- **`data` e records**: para definir os animais, os adotantes e os registos de adoção com campos nomeados.
- **Tipos algébricos de dados**: para representar espécies, sexos, portes e situações de erro.
- **`type`**: para dar nomes aos tipos das listas e ao estado do sistema.
- **Pattern matching**: para separar os casos das listas vazias e não vazias e aceder aos dados.
- **Guards**: para escolher o resultado de acordo com uma condição.
- **Recursividade**: para percorrer as listas e calcular resultados.
- **Funções puras**: para consultar e atualizar dados sem alterar as listas originais.
- **Funções de ordem superior**: funções que recebem outras funções como argumentos.
- **`map`**: para transformar os elementos de uma lista.
- **`filter`**: para selecionar elementos de uma lista que satisfazem determinada condição.
- **`foldr`**: para agregar os elementos de uma lista através de associação à direita.
- **`foldl`**: para agregar os elementos de uma lista através de associação à esquerda.
- **Composição de funções (`.`)**: para combinar várias operações.
- **Funções lambda**: para definir funções anónimas.
- **`where`**: para definir funções auxiliares.
- **`let ... in`**: para definir valores locais.
- **`Maybe`**: para representar a existência ou ausência de um resultado.
- **Polimorfismo**: para permitir que uma função seja utilizada com diferentes tipos de dados.
- **Restrições de tipos (`Eq`)**: para permitir a comparação de valores na função `contarPor`.
- **Imutabilidade**: as operações devolvem novos dados sem modificar os dados originais.
- **`IO`**: para apresentar informação no terminal.
- **Modularização**: para separar os tipos de dados, os dados iniciais, a lógica funcional, a apresentação e os testes.
- **Testes unitários**: para verificar o funcionamento individual das funções.
- **Testes de integração**: para verificar o funcionamento conjunto das funcionalidades.

## Autores

- Marta Monteiro - al2025163535
- Alexandre Sousa - al2025173550
- Beatriz Belo - al2024147689
