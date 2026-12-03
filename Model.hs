module Model where

--Model para criar tipos e datas
--Define os tipos de dados que vamos utilizar no projeto.

---------------------------------------------------------------------------------------

--Organização do ficheiro:
-- 1º - Identificadores e estado de corrida
-- 2º - Tipos de dados: Piloto, Equipa, Corrida e Resultado

---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------


-- 1º - Identificadores e estado de corrida:

--Identificadores
type PilotoId = Int
type EquipaId = Int
type CorridaId = Int


-- Estado de um piloto numa corrida
data EstadoCorrida = Terminou | Abandonou | Desqualificado
    deriving (Show, Eq)


---------------------------------------------------------------------------------------

--Notas da próxima parte:  
--        -Não associamos a equipa a um piloto, apenas um piloto a uma equipa para 
--      não criar inconsistências
--        -Equipa guarda os IDs dos seus pilotos.
--        -Resultado guarda o ID do piloto, o ID da corrida e o estado da corrida

---------------------------------------------------------------------------------------


-- 2º - TIPOS:


--Tipo Piloto

data Piloto = Piloto
    { idPiloto :: PilotoId
    , nomePiloto :: String
    , nacionalidade :: String
    , numeroPiloto :: Int
    } deriving (Show, Eq)



--Tipo Equipa

data Equipa = Equipa
    { idEquipa :: EquipaId
    , nomeEquipa :: String
    , paisEquipa :: String
    , pilotosEquipa :: [PilotoId]
    } deriving (Show, Eq)



--Tipo Corrida

data Corrida = Corrida
    { idCorrida :: CorridaId
    , nomeCorrida :: String
    , circuito :: String
    , paisCorrida :: String
    , numeroRonda :: Int
    } deriving (Show, Eq)


--Tipo Resultado

data Resultado = Resultado
    { pilotoResultado :: PilotoId
    , corridaResultado :: CorridaId
    , posicaoFinal :: Int
    , pontosObtidos :: Int
    , estadoResultado :: EstadoCorrida
    } deriving (Show, Eq)
