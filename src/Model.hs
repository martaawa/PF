module Model where

data Especie = Cao | Gato | Tartaruga | Coelho | Passaro 
    deriving (Show, Eq, Read)

data Sexo = Macho | Femea
    deriving (Show, Eq, Read)

data Porte = Pequeno | Medio | Grande
    deriving (Show, Eq, Read)

-- | Definição da entidade Animal
data Animal = Animal {
    idAnimal   :: Int,
    especie    :: Especie,
    sexo       :: Sexo,
    nome       :: String,
    porte      :: Porte,
    idade      :: Int,
    adotado    :: Bool
} deriving (Show, Eq)

type ListaDeAnimais = [Animal]

data Adotante = Adotante {
    idAdotante    :: Int,
    nomeAdotante  :: String,
    telefone      :: String,
    numeroAdocoes :: Int
} deriving (Show, Eq)

type ListaDeAdotantes = [Adotante]

-- | Definição da entidade Adocao (relação N:M)
data Adocao = Adocao {
    adocaoAnimalId   :: Int,
    adocaoAdotanteId :: Int
} deriving (Show, Eq)

type ListaDeAdocoes = [Adocao]

data ErroDominio
    = AnimalInexistente
    | AdotanteInexistente
    | AnimalJaAdotado
    | AdocaoInexistente
    | IdDuplicado
    | IdInvalido
    | IdadeInvalida
    | NomeVazio
    | TelefoneInvalido
    | FormatoInvalido
    | IdAlterado
    | FicheiroInexistente FilePath
    | ErroLeitura FilePath
    | ErroEscrita FilePath
    | ErroParsing FilePath Int String
    | NumeroAdocoesInvalido
    | AdocaoDuplicada
    | EstadoAdocaoInvalido
    | ContadorAdocoesInconsistente
    deriving (Show, Eq)

type Estado = (ListaDeAnimais, ListaDeAdotantes, ListaDeAdocoes)