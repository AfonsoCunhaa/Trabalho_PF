
module Registration where

import Model

import Data.List (nub)

import Data.Char (isSpace)

-- Verifica se um texto esta vazio ou contem apenas espacos
textoVazio :: String -> Bool
textoVazio = all isSpace


--Este ficheiro contém funções de registo e validação de novos elementos

---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------



-- (1) Funcao para registar um novo piloto
registarPiloto :: Piloto -> [Piloto] -> Either String [Piloto]

registarPiloto novoPiloto pilotos
    | idPiloto novoPiloto <= 0 =
        Left "O ID do piloto deve ser positivo"

    | numeroPiloto novoPiloto <= 0 =
        Left "O número do piloto deve ser positivo"

    | textoVazio (nomePiloto novoPiloto) =
        Left "O nome do piloto não pode estar vazio"

    | textoVazio (nacionalidade novoPiloto) =
        Left "A nacionalidade não pode estar vazia"

    | any ((== idPiloto novoPiloto) . idPiloto) pilotos =
        Left "Já existe um piloto com esse ID"

    | any ((== numeroPiloto novoPiloto) . numeroPiloto) pilotos =
        Left "Esse número de piloto já está a ser utilizado"

    | otherwise =
        Right (pilotos ++ [novoPiloto])








-- (2) Funcao para registar uma nova equipa
registarEquipa :: Equipa -> [Piloto] -> [Equipa] -> Either String [Equipa]

registarEquipa novaEquipa pilotos equipas
    | idEquipa novaEquipa <= 0 =
        Left "O ID da equipa deve ser positivo"

    | textoVazio (nomeEquipa novaEquipa) =
        Left "O nome da equipa não pode estar vazio"

    | textoVazio (paisEquipa novaEquipa) =
        Left "O país da equipa não pode estar vazio"

    | any ((== idEquipa novaEquipa) . idEquipa) equipas =
        Left "Já existe uma equipa com esse ID"

    | any ((== nomeEquipa novaEquipa) . nomeEquipa) equipas =
        Left "Já existe uma equipa com esse nome"

    | length (pilotosEquipa novaEquipa) /= length (nub (pilotosEquipa novaEquipa)) =
        Left "Existem pilotos repetidos nesta equipa"

    | any (\pid -> not (any ((== pid) . idPiloto) pilotos))
          (pilotosEquipa novaEquipa) =
        Left "Um ou mais pilotos indicados não existem"

    | any (\pid -> any (\e -> pid `elem` pilotosEquipa e) equipas)
          (pilotosEquipa novaEquipa) =
        Left "Um ou mais pilotos já pertencem a outra equipa"

    | otherwise =
        Right (equipas ++ [novaEquipa])









-- (3) Funcao para registar uma nova corrida
registarCorrida :: Corrida -> [Corrida] -> Either String [Corrida]

registarCorrida novaCorrida corridas
    | idCorrida novaCorrida <= 0 =
        Left "O ID da corrida tem de ser positivo"

    | numeroRonda novaCorrida <= 0 =
        Left "O número da ronda tem de ser positivo"

    | textoVazio (nomeCorrida novaCorrida) =
        Left "O nome da corrida não pode estar vazio"

    | textoVazio (circuito novaCorrida) =
        Left "O nome do circuito não pode estar vazio"

    | textoVazio (paisCorrida novaCorrida) =
        Left "O país da corrida não pode estar vazio"

    | any ((== idCorrida novaCorrida) . idCorrida) corridas =
        Left "Já existe uma corrida com esse ID"

    | any ((== numeroRonda novaCorrida) . numeroRonda) corridas =
        Left "Esse número de ronda já se encontra ocupado"

    | otherwise =
        Right (corridas ++ [novaCorrida])










-- (4) Funcao para registar um novo resultado

--(4.1 - Função Auxiliar) Devolve os pontos correspondentes a uma posicao na F1
pontosPorPosicao :: Int -> Int
pontosPorPosicao posicao =
    case posicao of
        1  -> 25
        2  -> 18
        3  -> 15
        4  -> 12
        5  -> 10
        6  -> 8
        7  -> 6
        8  -> 4
        9  -> 2
        10 -> 1
        _  -> 0


--(4.2 - Função Principal)
registarResultado :: Resultado -> [Piloto] -> [Corrida] -> [Resultado] -> Either String [Resultado]

registarResultado novoResultado pilotos corridas resultados
    | not (any ((== pilotoResultado novoResultado) . idPiloto) pilotos) =
        Left "O piloto indicado não existe"

    | not (any ((== corridaResultado novoResultado) . idCorrida) corridas) =
        Left "A corrida indicada não existe"

    | any (\r ->
        pilotoResultado r == pilotoResultado novoResultado &&
        corridaResultado r == corridaResultado novoResultado
        ) resultados =
        Left "O piloto já tem um resultado registado nesta corrida"

    | posicaoFinal novoResultado < 1 =
        Left "A posição final tem de ser superior a zero"

    | posicaoFinal novoResultado > length pilotos =
        Left "A posição final ultrapassa o námero de participantes"

    | any (\r ->
        corridaResultado r == corridaResultado novoResultado &&
        posicaoFinal r == posicaoFinal novoResultado
        ) resultados =
        Left "Essa posição já se encontra ocupada nesta corrida"

    | pontosObtidos novoResultado < 0 =
        Left "Os pontos não podem ser negativos"

    | estadoResultado novoResultado /= Terminou &&
      pontosObtidos novoResultado /= 0 =
        Left "Pilotos que abandonam ou são desqualificados não recebem qualquer ponto"

    | estadoResultado novoResultado == Terminou &&
      pontosObtidos novoResultado /= pontosPorPosicao (posicaoFinal novoResultado) =
        Left "Os pontos não correspondem à posição final"

    | otherwise =
        Right (resultados ++ [novoResultado])


