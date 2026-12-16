# PF
🐾 SISTEMA DE GESTÃO DE ANIMAIS DOMÉSTICOS PARA ADOÇÃO 🐾

<img width="2048" height="2048" alt="image" src="https://github.com/user-attachments/assets/668861ef-a58e-4b15-9c0b-fb72d251e2bf" />

## Sobre o projeto

Este projeto foi desenvolvido para a **Unidade Curricular de Programação Funcional**, da Licenciatura em Engenharia Informática da Universidade de Trás-os-Montes e Alto Douro (UTAD).

Desenvolvemos um sistema em Haskell para gerir animais disponíveis para adoção, registar animais e adotantes, realizar e cancelar adoções, pesquisar animais por características e consultar estatísticas.

O sistema destina-se aos funcionários de um centro de adoção, que o utilizam para atender os adotantes: consultar os animais disponíveis, registar os adotantes e registar as adoções.

O sistema permite também guardar e recuperar os dados através de ficheiros de texto, garantindo a persistência dos dados entre diferentes execuções da aplicação.

## Objetivos da 1.ª Fase

Nesta primeira etapa, o objetivo consistiu em modelar a estrutura de dados e implementar as operações funcionais essenciais:

- Definição dos tipos de dados para Animais, Adotantes e Adoções.
- Modularização do código em camadas (`Model`, `Domain` e `Dados`).
- Implementação de funções de pesquisa, consulta de disponibilidade e registo de adoções.
- Utilização de recursividade, pattern matching e guards.
- Implementação de funções puras.
- Suíte de testes unitários integrados com o **Cabal**.

## Objetivos da 2.ª Fase

Nesta segunda etapa, o objetivo consistiu em desenvolver e melhorar a lógica funcional do sistema:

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

Nesta terceira etapa, o objetivo consiste em completar a aplicação, organizar a sua estrutura e implementar a persistência dos dados:

- Criação de uma aplicação completa, executável e fácil de demonstrar.
- Separação da entrada e saída (`IO`) da lógica funcional.
- Organização do código em módulos.
- Integração das funcionalidades das fases anteriores.
- Manutenção das funções puras no núcleo da aplicação.
- Implementação da leitura e escrita de ficheiros.
- Criação dos ficheiros de dados de animais, adotantes e adoções.
- Implementação de parsing e serialização dos dados.
- Conversão segura dos dados externos através de `readMaybe`.
- Validação individual dos dados carregados.
- Validação da consistência do estado completo da aplicação.
- Tratamento de erros de leitura, escrita e parsing.
- Identificação do ficheiro e da linha onde ocorreu um erro.
- Integração da persistência na aplicação.
- Criação de testes de validação, parsing e persistência.
- Atualização da configuração do Cabal.
- Atualização da documentação do projeto.

Nesta fase, a aplicação, a apresentação dos resultados e a modularização do código são desenvolvidas separadamente da leitura e escrita de ficheiros, do parsing, da validação e do tratamento de erros.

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
│   ├── Dados.hs
│   ├── Aplicacao.hs
│   ├── Apresentacao.hs
│   ├── Parsing.hs
│   └── Persistencia.hs
├── app/
│   └── Main.hs
├── data/
│   ├── animais.txt
│   ├── adotantes.txt
│   └── adocoes.txt
└── test/
    └── spec.hs
```

- **Model.hs**: contém os tipos de dados utilizados no sistema, nomeadamente `Animal`, `Adotante`, `Adocao`, `Especie`, `Sexo`, `Porte`, `Estado` e `ErroDominio`.
- **Dados.hs**: contém as listas iniciais de animais, adotantes e adoções, bem como dados adicionais para testar as funcionalidades.
- **Domain.hs**: contém as funções responsáveis pela lógica funcional do sistema, incluindo pesquisas, filtragem, disponibilidade, gestão de animais, adotantes, adoções, estatísticas, validação do estado completo e tratamento de erros.
- **Aplicacao.hs**: contém os cenários de demonstração da segunda fase (adoção e cancelamento com dados fixos). Não é utilizado pela aplicação final, que usa o menu do módulo `Apresentacao`.
- **Apresentacao.hs**: contém as operações de entrada e saída, a apresentação dos resultados e a interação com o utilizador através do terminal.
- **Parsing.hs**: contém as funções responsáveis pela conversão dos dados externos em estruturas Haskell e pela serialização dessas estruturas em texto.
- **Persistencia.hs**: contém as funções responsáveis pela leitura e escrita dos ficheiros, carregamento e armazenamento do estado e tratamento de exceções de IO.
- **Main.hs**: constitui o ponto de entrada da aplicação.
- **spec.hs**: contém os testes das funcionalidades implementadas, incluindo casos normais, casos limite, situações de erro, testes de integração, validação, parsing e persistência.
- **animais.txt**: contém os registos dos animais.
- **adotantes.txt**: contém os registos dos adotantes.
- **adocoes.txt**: contém os registos das adoções.

Esta organização permite separar os tipos de dados, os dados iniciais, a lógica funcional, a apresentação, as operações de entrada e saída, a persistência e os testes.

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

Na terceira fase, foi acrescentado `Read` aos tipos `Especie`, `Sexo` e `Porte`, permitindo converter os valores armazenados nos ficheiros através da função `readMaybe`.

## Dados dos adotantes

Criámos o tipo `Adotante` com `data` e records.

Cada adotante tem:

- Número de cliente (`idAdotante`).
- Nome (`nomeAdotante`).
- Número de telefone (`telefone`).
- Número de adoções (`numeroAdocoes`).

A lista inicial utilizada nos testes tem **3 adotantes**.

Definimos também `ListaDeAdotantes` com `type`, para representar uma lista de adotantes.

Os dados dos adotantes são validados antes de serem aceites pelo sistema.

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

```haskell
type Estado =
    (ListaDeAnimais, ListaDeAdotantes, ListaDeAdocoes)
```

Este tipo permite carregar, validar, atualizar e guardar o estado completo da aplicação.

## Funcionalidades implementadas

### 1. Listar animais

Os animais podem ser apresentados no terminal.

A apresentação dos dados encontra-se separada da lógica funcional do sistema, sendo responsabilidade do módulo `Apresentacao`.

### 2. Listar adotantes

Os adotantes registados podem ser apresentados no terminal.

A lista inicial de adotantes encontra-se definida no módulo `Dados`.

Na terceira fase, os adotantes também podem ser carregados a partir do ficheiro `data/adotantes.txt`.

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

Os resultados destas funções podem ser apresentados no terminal através do módulo `Apresentacao`.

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

Na terceira fase, o novo estado pode ser guardado nos ficheiros de dados através do módulo `Persistencia`.

### 9. Calcular o total de adoções

A função `totalDeAdocoes` soma o número de adoções de todos os adotantes da lista, utilizando a função de ordem superior `foldr`.

```haskell
totalDeAdocoes :: ListaDeAdotantes -> Int
totalDeAdocoes = foldr (\ad total -> numeroAdocoes ad + total) 0
```

O valor inicial do acumulador é zero e, para cada adotante, é acrescentado o respetivo número de adoções.

Este total corresponde às adoções registadas nos contadores dos clientes.

Na terceira fase, a função `validarEstado` verifica se os contadores individuais correspondem aos registos de adoção existentes.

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

Na terceira fase, foi acrescentada ao menu a opção de registar um animal. O utilizador indica o nome, a espécie, o sexo, o porte e a idade; o ID é atribuído automaticamente e o animal fica disponível para adoção. Se algum valor for inválido, é apresentada uma mensagem de erro e os dados não são alterados.

### 12. Consultar animais de um adotante

A função `animaisDeAdotante` recebe o ID de um cliente e a `ListaDeAdocoes`, devolvendo a lista com os IDs de todos os animais que foram adotados por esse cliente.

Utiliza recursividade, pattern matching e guards para percorrer os registos de adoção.

### 13. Pesquisa e filtragem de animais por características

Foram implementadas funções que permitem pesquisar animais de acordo com diferentes características:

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

A disponibilidade é atualizada após a realização ou o cancelamento de uma adoção.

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
- `proximoIdAdotante`: calcula o próximo ID de adotante.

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

Na gestão de animais, utilizamos `Either ErroDominio`.

- `Right` contém o resultado de uma operação válida.
- `Left` identifica a causa de uma falha.

Por exemplo, procurar um ID inexistente devolve `Left AnimalInexistente`; tentar remover um animal adotado devolve `Left AnimalJaAdotado`.

A função `mensagemErro` traduz estes valores em texto para apresentação.

A função `validarAnimal` verifica se o identificador é positivo, se o nome não está vazio e se a idade não é negativa.

Na terceira fase, o tipo `ErroDominio` foi atualizado para incluir erros relacionados com ficheiros, parsing e consistência dos dados.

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
- `validarAdotanteE`: realiza a validação utilizando `Either`, permitindo identificar a causa do erro.
- `adicionarAdotante`: adiciona um adotante, rejeitando IDs repetidos ou dados inválidos.
- `encontrarAdotante`: procura um adotante pelo seu ID.
- `removerAdotante`: remove um adotante que exista e ainda não tenha adoções.
- `atualizarAdotante`: atualiza os dados de um adotante sem permitir alterar o seu ID.
- `atualizarNomeAdotante`: atualiza o nome de um adotante.
- `atualizarTelefone`: atualiza o telefone, mantendo a validação dos dados.
- `proximoIdAdotante`: calcula o ID do próximo adotante, somando uma unidade ao maior ID existente.

As operações de gestão de adotantes utilizam `Maybe`, devolvendo `Nothing` quando a operação não é válida.

A função `validarAdotanteE` permite obter informações mais detalhadas sobre os erros durante o parsing e a validação dos dados externos.

Na terceira fase, foi acrescentada ao menu a opção de registar um adotante. O utilizador indica o nome e o telefone, o ID é atribuído automaticamente e o número de adoções começa em 0. Este número aumenta a cada adoção e diminui quando uma adoção é cancelada.

Foi também acrescentada a opção de remover um adotante. Só é possível remover um adotante que não tenha adoções, para que não fiquem registos de adoção associados a um adotante que já não existe.

### 21. Realização e cancelamento de adoções

A função `realizarAdocao` verifica se o animal e o adotante existem e se o animal está disponível.

Quando a operação é válida, marca o animal como adotado, atualiza o contador do adotante e acrescenta um registo à lista de adoções.

A função `cancelarAdocao` desfaz uma adoção existente. Para isso:

- Marca o animal como disponível.
- Diminui o contador do adotante.
- Remove o respetivo registo da lista de adoções.

Se a adoção não existir ou os dados forem inválidos, devolve `Nothing`.

Na terceira fase, estas operações foram integradas com a persistência dos dados, permitindo guardar as alterações nos ficheiros.

### 22. Separação da lógica funcional do IO

A lógica funcional encontra-se principalmente no módulo `Domain`, onde são utilizadas funções puras para consultar, filtrar, atualizar e transformar os dados.

O módulo `Parsing` também utiliza funções puras para converter e serializar os dados.

As operações de apresentação dos resultados encontram-se no módulo `Apresentacao`.

As operações de leitura e escrita de ficheiros encontram-se no módulo `Persistencia`.

As principais funções do módulo `Apresentacao` são:

- `menu`: apresenta as opções e chama a operação escolhida.
- `executarAdocao` e `executarCancelamento`: leem os IDs e realizam ou cancelam uma adoção. 
- `atualizarEstado`: guarda o novo estado e, se a escrita falhar, mantém o estado anterior.
- `mostrarEstatisticas`: apresenta os resultados das estatísticas.
- `registarAdotante`: lê o nome e o telefone, atribui o ID seguinte e regista um novo adotante.
- `eliminarAdotante`: lê o ID e remove o adotante, se não tiver adoções.
- `registarAnimal`: lê o nome, a espécie, o sexo, o porte e a idade, converte a espécie, o sexo e o porte com `readMaybe`, atribui o ID seguinte com `proximoIdAnimal` e regista o animal com `adicionarAnimal`, que indica o motivo de um eventual erro.

Esta separação permite testar as funções dos módulos `Domain` e `Parsing` independentemente das operações de entrada e saída.

### 23. Integração das funcionalidades

As funcionalidades desenvolvidas nas fases anteriores foram integradas na aplicação através dos módulos `Apresentacao` e `Main`.

O sistema permite:

1. Consultar os animais disponíveis.
2. Consultar os adotantes registados.
3. Realizar uma adoção.
4. Cancelar uma adoção.
5. Consultar os animais adotados.
6. Pesquisar animais pelo nome.
7. Consultar todos os animais e as adoções registadas.
8. Consultar as estatísticas calculadas através de folds.
9. Carregar os dados dos ficheiros.
10. Guardar as alterações efetuadas.
11. Registar um novo adotante.
12. Remover um adotante.
13. Registar um novo animal.

Após a realização de uma adoção, as listas atualizadas são utilizadas nas restantes funcionalidades.

Desta forma, as pesquisas, a disponibilidade e as estatísticas refletem as alterações efetuadas durante a execução do programa.

### 24. Validação do estado completo

Na terceira fase, foi implementada a função `validarEstado`, responsável por verificar a consistência das três listas que constituem o estado da aplicação.

```haskell
validarEstado :: Estado -> Either ErroDominio Estado
```

Esta função verifica:

- Se os animais possuem dados válidos.
- Se os adotantes possuem dados válidos.
- Se existem identificadores de animais duplicados.
- Se existem identificadores de adotantes duplicados.
- Se todas as adoções referenciam animais existentes.
- Se todas as adoções referenciam adotantes existentes.
- Se existe mais do que uma adoção para o mesmo animal.
- Se o estado de adoção dos animais corresponde aos registos existentes.
- Se o número de adoções de cada adotante corresponde aos respetivos registos.

Foram implementadas as seguintes funções auxiliares:

| Função | Descrição |
|---|---|
| `semDuplicados` | Verifica se uma lista possui elementos repetidos. |
| `validarListaAnimais` | Valida todos os animais da lista. |
| `validarListaAdotantes` | Valida todos os adotantes da lista. |
| `validarReferenciasAdocoes` | Verifica se os animais e adotantes das adoções existem. |
| `validarEstadoAdocoes` | Verifica a correspondência entre o estado dos animais e as adoções. |
| `validarContadoresAdocoes` | Verifica os contadores de adoções dos adotantes. |
| `validarEstado` | Valida o estado completo da aplicação. |

A função `semDuplicados` utiliza recursividade, pattern matching e guards.

```haskell
semDuplicados :: Eq a => [a] -> Bool
semDuplicados [] = True
semDuplicados (x:xs)
    | x `elem` xs = False
    | otherwise   = semDuplicados xs
```

A função é polimórfica, podendo ser utilizada com diferentes tipos de dados que permitam comparações através de `Eq`.

Se o estado for válido, a função `validarEstado` devolve `Right` com o estado recebido.

Caso exista alguma inconsistência, devolve `Left` com o erro correspondente.

Um estado vazio também é considerado válido.

### 25. Parsing dos dados

Foi criado o módulo `Parsing.hs`, responsável pela conversão dos dados externos, armazenados como texto, em estruturas de dados utilizadas pela aplicação.

O parsing permite interpretar os campos de cada linha dos ficheiros e construir os respetivos valores Haskell.

Por exemplo, a linha:

```text
1;Cao;Macho;Jack;Medio;5;False
```

É convertida para:

```haskell
Animal 1 Cao Macho "Jack" Medio 5 False
```

Foi utilizada a função `readMaybe`, disponível no módulo `Text.Read`, para converter os valores de forma segura.

Ao contrário de `read`, a função `readMaybe` devolve `Nothing` quando não consegue realizar a conversão, evitando exceções provocadas por valores inválidos.

Foram implementadas as seguintes funções:

| Função | Descrição |
|---|---|
| `separarCampos` | Separa os campos de uma linha através do carácter `;`. |
| `parseAnimal` | Converte uma linha num valor do tipo `Animal`. |
| `parseAdotante` | Converte uma linha num valor do tipo `Adotante`. |
| `parseAdocao` | Converte uma linha num valor do tipo `Adocao`. |
| `parseAnimais` | Converte o conteúdo do ficheiro numa lista de animais. |
| `parseAdotantes` | Converte o conteúdo do ficheiro numa lista de adotantes. |
| `parseAdocoes` | Converte o conteúdo do ficheiro numa lista de adoções. |
| `parseEstado` | Converte e valida o estado completo da aplicação. |

Por exemplo:

```haskell
parseAnimal "animais.txt" 1
    "1;Cao;Macho;Jack;Medio;5;False"
```

Resultado:

```haskell
Right (Animal 1 Cao Macho "Jack" Medio 5 False)
```

Quando é encontrado um valor inválido:

```haskell
parseAnimal "animais.txt" 1
    "1;Elefante;Macho;Jack;Medio;5;False"
```

Resultado:

```haskell
Left (ErroParsing "animais.txt" 1
      "Valor invalido no campo especie")
```

O erro identifica:

- O ficheiro onde ocorreu o problema.
- O número da linha.
- A descrição do erro.

O módulo `Parsing` utiliza funções puras, mantendo a conversão dos dados separada das operações de leitura e escrita.

### 26. Serialização dos dados

A serialização consiste na operação inversa do parsing.

Permite converter as estruturas Haskell em texto, para que possam ser armazenadas nos ficheiros.

Foram implementadas as seguintes funções:

- `serializarAnimal`
- `serializarAdotante`
- `serializarAdocao`
- `serializarAnimais`
- `serializarAdotantes`
- `serializarAdocoes`
- `serializarEstado`

Por exemplo:

```haskell
serializarAnimal
    (Animal 1 Cao Macho "Jack" Medio 5 False)
```

Resultado:

```text
1;Cao;Macho;Jack;Medio;5;False
```

A serialização permite guardar os dados num formato que pode ser novamente interpretado pelas funções de parsing.

Foram também criados testes para verificar se os dados obtidos após serializar e realizar novamente o parsing são iguais aos dados originais.

### 27. Leitura e escrita de ficheiros

Foi criado o módulo `Persistencia.hs`, responsável pelas operações de entrada e saída relacionadas com os ficheiros.

Este módulo permite:

- Ler o conteúdo dos ficheiros.
- Escrever dados nos ficheiros.
- Criar a pasta de dados quando necessário.
- Verificar a existência dos ficheiros.
- Tratar erros de leitura e escrita.
- Carregar o estado completo da aplicação.
- Validar o estado antes de guardar os dados.
- Verificar se os dados respeitam o formato dos ficheiros.

As principais funções são:

| Função | Descrição |
|---|---|
| `lerFicheiro` | Lê o conteúdo de um ficheiro. |
| `escreverFicheiro` | Escreve conteúdo num ficheiro. |
| `validarFormato` | Verifica se os dados podem ser representados corretamente nos ficheiros. |
| `carregarEstado` | Carrega, converte e valida os dados dos três ficheiros. |
| `guardarEstado` | Valida, serializa e guarda o estado completo. |

A função `lerFicheiro` possui o seguinte tipo:

```haskell
lerFicheiro :: FilePath -> IO (Either ErroDominio String)
```

A função `escreverFicheiro` possui o seguinte tipo:

```haskell
escreverFicheiro :: FilePath -> String -> IO (Either ErroDominio ())
```

A utilização de `IO` permite realizar operações sobre os ficheiros, enquanto `Either` permite representar o sucesso ou a ocorrência de um erro.

As exceções de entrada e saída são tratadas através de `try` e `IOException`.

### 28. Ficheiros de dados

Foi criada a pasta `data`, que contém os três ficheiros utilizados pela aplicação.

```text
data/
├── animais.txt
├── adotantes.txt
└── adocoes.txt
```

Cada linha representa um registo e os campos são separados pelo carácter ponto e vírgula (`;`).

#### animais.txt

Cada linha contém os seguintes campos:

```text
IdAnimal;Especie;Sexo;Nome;Porte;Idade;Adotado
```

Exemplo:

```text
1;Cao;Macho;Jack;Medio;5;False
2;Gato;Macho;Teco;Medio;13;True
3;Cao;Macho;Max;Grande;2;False
```

#### adotantes.txt

Cada linha contém os seguintes campos:

```text
IdAdotante;Nome;Telefone;NumeroAdocoes
```

Exemplo:

```text
1;Mariana;912345678;2
2;Joaquim;923456789;0
3;Ana;934567890;2
```

#### adocoes.txt

Cada linha contém os seguintes campos:

```text
IdAnimal;IdAdotante
```

Exemplo:

```text
2;1
10;1
5;3
6;3
```

Os cabeçalhos apresentados nesta documentação servem apenas para explicar o formato e não devem ser incluídos nos ficheiros.

Os ficheiros podem estar vazios quando não existem registos.

As linhas em branco são ignoradas, mas a numeração das linhas mantém-se, para que os erros indiquem sempre a linha correta.

### 29. Carregamento do estado

A função `carregarEstado` é responsável por recuperar os dados armazenados nos ficheiros.

```haskell
carregarEstado :: IO (Either ErroDominio Estado)
```

O carregamento é realizado através dos seguintes passos:

1. Leitura do ficheiro `animais.txt`.
2. Leitura do ficheiro `adotantes.txt`.
3. Leitura do ficheiro `adocoes.txt`.
4. Conversão dos dados através das funções de parsing.
5. Validação individual dos registos.
6. Validação da consistência do estado completo.
7. Devolução do estado ou do erro correspondente.

Se todos os dados forem válidos, a função devolve `Right` com o estado completo.

Caso exista algum problema, devolve `Left` com o erro correspondente.

Desta forma, a aplicação não aceita estados inválidos provenientes dos ficheiros.

### 30. Armazenamento do estado

A função `guardarEstado` é responsável por guardar o estado completo da aplicação.

```haskell
guardarEstado :: Estado -> IO (Either ErroDominio ())
```

Antes de guardar os dados, são realizadas as seguintes operações:

1. Validação do estado completo.
2. Validação do formato dos dados.
3. Serialização das listas de animais, adotantes e adoções.
4. Escrita dos dados nos respetivos ficheiros.

A função `validarFormato` permite detetar valores que não podem ser representados corretamente no formato utilizado.

Por exemplo, um nome que contenha o carácter `;` pode interferir com a separação dos campos.

Caso o estado ou o formato sejam inválidos, a escrita não é iniciada.

Quando a operação é bem-sucedida, a função devolve:

```haskell
Right ()
```

Quando ocorre um erro, devolve `Left` com a respetiva causa.

### 31. Tratamento de erros de ficheiros e dados externos

Na terceira fase, foram acrescentadas novas situações de erro ao tipo `ErroDominio`.

| Erro | Descrição |
|---|---|
| `FicheiroInexistente` | O ficheiro indicado não existe. |
| `ErroLeitura` | Ocorreu um erro durante a leitura de um ficheiro. |
| `ErroEscrita` | Ocorreu um erro durante a escrita de um ficheiro. |
| `ErroParsing` | Foi encontrado um registo inválido durante a conversão dos dados. |
| `NumeroAdocoesInvalido` | O número de adoções é negativo. |
| `AdocaoDuplicada` | Existe mais do que uma adoção para o mesmo animal. |
| `EstadoAdocaoInvalido` | O estado de adoção de um animal não corresponde aos registos existentes. |
| `ContadorAdocoesInconsistente` | O contador de um adotante não corresponde ao número de adoções registadas. |

Foram mantidos os erros implementados nas fases anteriores:

- `AnimalInexistente`
- `AdotanteInexistente`
- `AnimalJaAdotado`
- `IdDuplicado`
- `IdInvalido`
- `IdadeInvalida`
- `NomeVazio`
- `TelefoneInvalido`
- `EstadoInicialInvalido`
- `IdAlterado`

A função `mensagemErro` foi atualizada para apresentar mensagens correspondentes aos novos erros.

```haskell
mensagemErro :: ErroDominio -> String
```

A utilização de `Either` permite tratar as situações anómalas de forma consistente, evitando que os dados inválidos sejam aceites pelo sistema.

### 32. Integração da persistência na aplicação

A leitura e escrita dos ficheiros foram integradas na aplicação.

Quando o programa é iniciado, os dados são carregados através da função `carregarEstado`.

Se o carregamento for bem-sucedido, o estado obtido é utilizado pela aplicação.

Caso exista algum problema, é apresentada uma mensagem de erro.

Quando é realizada ou cancelada uma adoção, ou quando é registado ou removido um adotante, ou registado um animal, através do menu, é calculado um novo estado através das funções do domínio.

O novo estado é validado e guardado através da função `guardarEstado`.

Se a escrita for bem-sucedida, a aplicação passa a utilizar o novo estado.

Caso exista um erro, é apresentada a respetiva mensagem e mantém-se o estado anterior em memória.

Esta integração permite que os dados sejam recuperados após reiniciar a aplicação, mantendo a lógica funcional separada das operações de entrada e saída.

## Como executar

A aplicação encontra-se organizada nos seguintes módulos:

- `Aplicacao.hs`: contém os cenários de demonstração da segunda fase (adoção e cancelamento com dados fixos). Não é utilizado pela aplicação final, que usa o menu do módulo `Apresentacao`.
- `Apresentacao.hs`: apresenta os resultados no terminal e contém as operações de interação com o utilizador.
- `Parsing.hs`: converte os dados externos e serializa as estruturas Haskell.
- `Persistencia.hs`: realiza a leitura e escrita dos ficheiros.
- `Main.hs`: inicia a aplicação.

Assim, a lógica funcional continua separada da apresentação e das operações de persistência.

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

O programa carrega os dados armazenados na pasta `data` e permite interagir com as funcionalidades disponibilizadas através do terminal.

Os comandos devem ser executados na raiz do projeto, uma vez que os caminhos dos ficheiros de dados são relativos a essa pasta.

Na opção 13 (registar animal), a espécie, o sexo e o porte devem ser escritos com maiúscula, tal como no código: `Cao`, `Gato`, `Tartaruga`, `Coelho`, `Passaro`; `Macho`, `Femea`; `Pequeno`, `Medio`, `Grande`.

Se o Cabal mostrar o erro `permission denied (Acesso negado.)` por o projeto estar numa pasta do OneDrive, os comandos podem ser executados com `--builddir C:\cabal-build\PF` (por exemplo, `cabal run PF --builddir C:\cabal-build\PF`).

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

Também podemos experimentar a validação do estado:

```haskell
validarEstado
    (animaisIniciais, adotantesIniciais, adocoesIniciais)
```

Para experimentar o parsing:

```haskell
import Parsing

parseAnimal "animais.txt" 1
    "1;Cao;Macho;Jack;Medio;5;False"
```

Para experimentar o carregamento dos dados:

```haskell
import Persistencia

carregarEstado
```

Depois de alterar e guardar o código, podemos recarregá-lo com:

```haskell
:r
```

Para sair:

```haskell
:q
```

Ao contrário das fases anteriores, as alterações guardadas através do sistema de persistência podem ser recuperadas quando o programa é novamente executado.

## Testes

Os testes encontram-se no ficheiro `test/spec.hs` e são executados através do Cabal.

Foram desenvolvidos testes para verificar o funcionamento individual das funções, incluindo casos normais, casos limite, situações de erro e o funcionamento conjunto das funcionalidades.

Utilizamos **10 animais, 3 adotantes e 4 registos de adoção** nos testes, pois considerámos que listas reduzidas facilitam a verificação dos resultados.

Na terceira fase, foram acrescentados testes de validação do estado completo, parsing, serialização, persistência e casos adicionais de gestão e cancelamento.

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

O teste `testeCicloAdocao` verifica o registo de um animal e de um adotante, a realização da adoção e o respetivo cancelamento.

Ao cancelar a adoção, as três listas devem ficar iguais às do momento imediatamente anterior à adoção.

Estes testes verificam a integração entre a gestão de adoções, a atualização dos dados e a disponibilidade dos animais.

### 7. Testes de gestão de animais

Foram implementados 14 testes relacionados com a gestão de animais:

- `testeAdicionarAnimalValido`
- `testeAdicionarListaVazia`
- `testeAdicionarNomeVazio`
- `testeAdicionarIdInvalido`
- `testeProximoId`
- `testeRemoverAnimal`
- `testeRemoverUnicoAnimal`
- `testeRemoverAnimalAdotado`
- `testeRemoverAnimalInexistente`
- `testeAtualizarIdade`
- `testeAtualizarPorte`
- `testeAtualizarIdadeInvalida`
- `testeAtualizarAnimalInexistente`
- `testeAtualizarIdAlterado`

Estes testes verificam as operações de adição, remoção, atualização e validação dos animais.

### 8. Testes de composição e estatísticas

Foram implementados 4 testes relacionados com composição de funções e estatísticas:

- `testeNomesDisponiveis`
- `testeNomesAdotadosPor`
- `testeContarPor`
- `testeAdotanteComMaisAdocoes`

Estes testes verificam os resultados das funções que combinam operações de pesquisa, filtragem, transformação e agregação.

### 9. Testes de gestão de adotantes e cancelamento

Foram implementados 7 casos de teste:

- Atualização válida do telefone.
- Registo do primeiro adotante.
- Remoção do único adotante sem adoções.
- Registo de um adotante com telefone inválido.
- Registo de um adotante com ID repetido.
- Remoção de um adotante com adoções.
- Cancelamento de uma adoção pelo adotante errado.

Os testes verificam se as operações válidas devolvem os resultados esperados e se as operações inválidas devolvem `Nothing`.

### 9.1 Casos adicionais

Na terceira fase, foram acrescentados 12 casos de teste para funcionalidades principais que ainda não tinham testes:

- Atualização do nome de um animal.
- Atualização do nome de um animal para um nome vazio.
- Marcar um animal como adotado e depois como disponível (a lista volta a ser igual).
- Adoção com um adotante inexistente (as listas não são alteradas).
- Registo de um adotante com nome vazio.
- Remoção de um adotante inexistente.
- Atualização do telefone com um valor inválido.
- Atualização do nome de um adotante.
- Cancelamento de uma adoção que não existe.
- Cancelamento com um animal inexistente.
- Cálculo do próximo ID de adotante.
- Registo de um novo adotante com 0 adoções e contagem da primeira adoção.

### 10. Testes de validação do estado

Na terceira fase, foram implementados 10 testes de validação do estado completo.

| Teste | Descrição |
|---|---|
| `testeEstadoValido` | Verifica se o estado inicial é válido. |
| `testeEstadoVazio` | Verifica se um estado vazio é aceite. |
| `testeEstadoAnimalDuplicado` | Verifica a rejeição de IDs de animais duplicados. |
| `testeEstadoAdotanteDuplicado` | Verifica a rejeição de IDs de adotantes duplicados. |
| `testeEstadoAnimalInvalido` | Verifica a rejeição de animais com dados inválidos. |
| `testeReferenciaAnimalInexistente` | Verifica a rejeição de adoções com animais inexistentes. |
| `testeReferenciaAdotanteInexistente` | Verifica a rejeição de adoções com adotantes inexistentes. |
| `testeAdocaoDuplicada` | Verifica a rejeição de adoções duplicadas. |
| `testeEstadoAdocaoInconsistente` | Verifica inconsistências no estado de adoção dos animais. |
| `testeContadorInconsistente` | Verifica inconsistências nos contadores dos adotantes. |

Estes testes permitem verificar se os dados são consistentes antes de serem utilizados ou guardados pela aplicação.

### 11. Testes de parsing e serialização

Foram implementados 20 testes relacionados com a conversão dos dados.

| Teste | Descrição |
|---|---|
| `testeSepararCampos` | Verifica a separação dos campos. |
| `testeSepararCamposVazios` | Verifica a preservação de campos vazios. |
| `testeParseAnimalValido` | Verifica a conversão de um animal válido. |
| `testeParseEspecieInvalida` | Verifica a rejeição de uma espécie inválida. |
| `testeParseIdadeInvalida` | Verifica a rejeição de uma idade negativa. |
| `testeParseIdadeTexto` | Verifica a rejeição de uma idade representada por texto. |
| `testeParseCamposIncorretos` | Verifica a rejeição de um número incorreto de campos. |
| `testeParseAdotanteValido` | Verifica a conversão de um adotante válido. |
| `testeParseTelefoneInvalido` | Verifica a rejeição de um telefone inválido. |
| `testeParseAdocaoValida` | Verifica a conversão de uma adoção válida. |
| `testeParseAdocaoInvalida` | Verifica a rejeição de identificadores inválidos. |
| `testeParseFicheiroVazio` | Verifica a conversão de ficheiros vazios. |
| `testeParseNumeroLinha` | Verifica a identificação da linha onde ocorreu um erro. |
| `testeSerializarAnimal` | Verifica a serialização de um animal. |
| `testeSerializarAnimais` | Verifica a serialização e conversão da lista de animais. |
| `testeSerializarAdotantes` | Verifica a serialização e conversão da lista de adotantes. |
| `testeSerializarAdocoes` | Verifica a serialização e conversão da lista de adoções. |
| `testeParseEstadoCompleto` | Verifica a conversão do estado completo. |
| `testeParseLinhasEmBranco` | Verifica que as linhas em branco são ignoradas. |
| `testeParseLinhaErroComBrancos` | Verifica a linha do erro quando existem linhas em branco. |

Estes testes permitem verificar se os dados externos são convertidos corretamente e se os dados inválidos são rejeitados.

Também permitem verificar se a serialização e o parsing preservam os dados originais.

### 12. Testes de persistência

Foram implementados 12 testes relacionados com a leitura e escrita de ficheiros.

| Teste | Descrição |
|---|---|
| `testeFicheiroInexistente` | Verifica o tratamento de um ficheiro inexistente. |
| `testeEscritaLeitura` | Verifica a escrita e leitura de um ficheiro. |
| `testeErroEscrita` | Verifica o tratamento de um erro de escrita. |
| `testeFormatoValido` | Verifica a aceitação de um formato válido. |
| `testeFormatoInvalido` | Verifica a rejeição de dados incompatíveis com o formato. |
| `testeGuardarEstadoInvalido` | Verifica a rejeição de um estado inválido. |
| `testeGuardarCarregarEstado` | Verifica se o estado guardado é igual ao estado carregado. |
| `testePersistenciaAdocao` | Verifica se uma nova adoção é guardada corretamente. |
| `testePersistenciaEstadoVazio` | Verifica a escrita e leitura de um estado vazio. |
| `testeCarregarDadosInvalidos` | Verifica a rejeição de dados mal formatados. |
| `testePreservarEstado` | Verifica se os dados anteriores são preservados perante uma falha de validação. |
| `testeCarregarSemDados` | Verifica o erro quando a pasta `data` não existe. |

Os testes de persistência utilizam pastas temporárias para evitar alterações nos ficheiros reais da aplicação.

Foram implementadas as funções auxiliares:

- `criarPastaTeste`: cria uma pasta temporária exclusiva para os testes.
- `comPastaTeste`: executa um teste dentro da pasta temporária.

A função `bracket` é utilizada para garantir a remoção da pasta temporária após a execução do teste.

Desta forma, os testes podem ser executados sem modificar os dados reais armazenados na pasta `data`.

### 13. Casos normais, casos limite e situações de erro

Os testes encontram-se organizados de acordo com diferentes situações.

**Casos normais:**

- Pesquisar animais existentes.
- Pesquisar animais por várias características.
- Consultar animais disponíveis e adotados.
- Realizar uma adoção válida.
- Calcular estatísticas sobre os animais.
- Calcular o número de adoções.
- Validar um estado correto.
- Converter dados válidos.
- Serializar dados.
- Ler e escrever ficheiros.
- Guardar e recuperar o estado completo.

**Casos limite:**

- Pesquisar numa lista vazia.
- Pesquisar características sem resultados.
- Verificar a disponibilidade numa lista vazia.
- Calcular estatísticas sobre listas vazias.
- Calcular o total de elementos de uma lista vazia.
- Validar um estado vazio.
- Converter ficheiros vazios.
- Separar campos vazios.
- Guardar e carregar um estado vazio.

**Situações de erro:**

- Consultar um animal inexistente.
- Tentar adotar um animal já adotado.
- Tentar realizar uma adoção com um identificador inexistente.
- Tentar adicionar um animal com idade negativa.
- Tentar adicionar um animal com um identificador duplicado.
- Carregar uma espécie inválida.
- Carregar um telefone inválido.
- Carregar dados com um número incorreto de campos.
- Ler um ficheiro inexistente.
- Escrever num caminho inválido.
- Guardar um estado inconsistente.
- Carregar adoções com referências inexistentes.
- Carregar dados com contadores de adoções inconsistentes.

### 14. Resultados esperados das estatísticas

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

### 15. Executar os testes

Na pasta principal do projeto, executar:

```bash
cabal test --test-show-details=direct
```

O ficheiro `spec.hs` contém **114 resultados de testes**, distribuídos pelos seguintes grupos:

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
| Validação do estado | 10 |
| Parsing e serialização | 20 |
| Persistência | 12 |
| Casos adicionais (gestão e cancelamento) | 12 |
| **Total** | **114** |

Na terceira fase, foram acrescentados **54 novos resultados de testes** aos 60 resultados das fases anteriores.

Cada resultado apresenta `True` quando a respetiva verificação é bem-sucedida ou `False` quando falha.

Foi utilizada a função `exitFailure` para informar o Cabal quando existem testes a falhar.

Quando todas as verificações da terceira fase forem bem-sucedidas, será apresentado:

```text
Testes da fase 3: 54/54
```

Quando todas as verificações do projeto forem bem-sucedidas, será apresentada a seguinte mensagem:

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
- **`all`**: para verificar se todos os elementos de uma lista satisfazem uma condição.
- **`foldr`**: para agregar os elementos de uma lista através de associação à direita.
- **`foldl`**: para agregar os elementos de uma lista através de associação à esquerda.
- **Composição de funções (`.`)**: para combinar várias operações.
- **Funções lambda**: para definir funções anónimas.
- **`where`**: para definir funções auxiliares.
- **`let ... in`**: para definir valores locais.
- **`Maybe`**: para representar a existência ou ausência de um resultado.
- **`Either`**: para representar o sucesso de uma operação ou a causa de um erro.
- **Polimorfismo**: para permitir que uma função seja utilizada com diferentes tipos de dados.
- **Restrições de tipos (`Eq`)**: para permitir a comparação de valores em funções como `contarPor` e `semDuplicados`.
- **`deriving`**: para obter automaticamente instâncias de classes como `Show`, `Eq` e `Read`.
- **Imutabilidade**: as operações devolvem novos dados sem modificar os dados originais.
- **`IO`**: para apresentar informação no terminal e realizar operações sobre ficheiros.
- **Notação `do`**: para organizar operações sequenciais com `IO` e `Either`.
- **`readMaybe`**: para converter valores de texto de forma segura.
- **Parsing**: para converter dados externos em estruturas Haskell.
- **Serialização**: para converter estruturas Haskell em texto.
- **Persistência**: para guardar e recuperar dados entre diferentes execuções.
- **`try` e `IOException`**: para tratar exceções relacionadas com operações de entrada e saída.
- **`bracket`**: para gerir recursos e remover as pastas temporárias utilizadas nos testes.
- **Validação de dados**: para verificar a validade dos registos e a consistência do estado completo.
- **Modularização**: para separar os tipos de dados, os dados iniciais, a lógica funcional, a apresentação, o parsing, a persistência e os testes.
- **Testes unitários**: para verificar o funcionamento individual das funções.
- **Testes de integração**: para verificar o funcionamento conjunto das funcionalidades.
- **Testes de persistência**: para verificar a leitura, escrita e recuperação dos dados.

## Limitações e melhorias futuras

Apesar das funcionalidades implementadas, existem algumas possibilidades de melhoria:

- Disponibilizar através do menu as restantes operações de gestão (remover e atualizar animais e atualizar adotantes).
- Melhorar a apresentação dos dados no terminal.
- Adicionar datas aos registos de adoção.
- Manter um histórico de adoções canceladas.
- Implementar cópias de segurança dos ficheiros.
- Implementar uma interface gráfica.
- Acrescentar novas estatísticas.
- Utilizar um formato de armazenamento mais estruturado.
- Implementar escrita transacional dos ficheiros.

Atualmente, os três ficheiros de dados são escritos separadamente. Caso ocorra um erro durante a escrita, poderá existir uma atualização parcial dos ficheiros.

A implementação de escrita transacional permitiria garantir que todos os ficheiros são atualizados em conjunto ou que nenhuma alteração é aplicada.

## Conclusão

Ao longo das três fases do projeto, foram aplicados os principais conceitos de programação funcional abordados na unidade curricular.

Na primeira fase, foi desenvolvido o modelo de dados e foram implementadas as operações funcionais essenciais.

Na segunda fase, foram desenvolvidas as regras de negócio, as pesquisas, as estatísticas, os pipelines de transformação de dados e o tratamento de erros através de `Maybe` e `Either`.

Na terceira fase, foram integradas as funcionalidades na aplicação e implementadas as operações de leitura e escrita de ficheiros, parsing, serialização, validação dos dados externos e tratamento de erros de persistência.

A organização modular permite manter a lógica funcional separada das operações de entrada e saída, facilitando a manutenção e os testes do sistema.

A persistência permite guardar e recuperar o estado da aplicação entre diferentes execuções.

Os testes desenvolvidos ao longo das três fases permitem verificar o funcionamento individual e conjunto das funcionalidades, abrangendo casos normais, casos limite e situações de erro.

## Autores

- Marta Monteiro - al2025163535
- Alexandre Sousa - al2025173550
- Beatriz Belo - al2024147689
