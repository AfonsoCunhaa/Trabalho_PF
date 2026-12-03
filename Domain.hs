
module Domain where

import Model

import Data.List (sortOn)

--Para criar funções que trabalham com os dados e executam as regras do projeto.
--Funções de consulta, cálculo e estatísticas

---------------------------------------------------------------------------------------

--Organização do ficheiro:

--       1 - FUNÇÕES BASE:
--                 1.1 - Funções relativas ao tipo Piloto
--                 1.2 - Funções relativas ao tipo Equipa
--                 1.3 - Funções relativas ao tipo Corrida
--                 1.4 - Funções relativas ao tipo Resultado
--       2 - FUNÇÕES CHAVE:
--                 2.1 - Funções que calculam média de pontos por corrida de pilotos e equipas
--                 2.2 - Funções que apresentam todos os resultados de piloto e equipas
--                 2.3 - Funções que apresentam tabela de classificação de pilotos e equipas    

---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------

-- Notas iniciais:
--
--         -Existem funções relativas aos 4 tipos de dados: Piloto, Equipa, Corrida e Resultado.
--
--         -Algumas delas serão mais úteis/importantes do que outras na versão final do projeto,
--   sendo que nesta segunda etapa, o objetivo foi adaptá-las de acordo com a proposta de implementação da respetiva etapa do projeto
--
--         -Algumas funções são de contagem, outras de verificação, outras de cálculo, etc.
--
--         -Nesta segunda etapa passámos de 20 a 25 funções, removendo uma do tipo Piloto, adaptando todas as outras de acordo 
--   com a proposta da etapa, e adicionando 6 novas funções no final do ficheiro, estas de acordo com as 
--   sugestões dos docentes após revisão da 1ª etapa.



-------------------------------------------------------------------------------------

-- 1 - FUNÇÕES BASE

--Funcoes relativas ao tipo Piloto (6)

--Em 1 3 e 5, ficou pid e eid pois são os IDs do piloto e da equipa, respetivamente,
--pois apenas ID já é uma função que já existe no Haskell


-- (1) Funcao para calcular os pontos de um piloto
obterPontos :: PilotoId -> [Resultado] -> Int
obterPontos pid resultados =
    foldr (\r total ->
        if pilotoResultado r == pid
        then pontosObtidos r + total
        else total) 0 resultados


-- (2) Funcao que devolve o numero de pilotos numa lista
contarPilotos :: [Piloto] -> Int
contarPilotos = length


-- (3) Funcao que conta os pilotos de uma equipa
contarPilotosEquipa :: EquipaId -> [Equipa] -> Int
contarPilotosEquipa eid equipas =
    sum (map (length . pilotosEquipa)
        (filter ((== eid) . idEquipa) equipas))


-- (4) Funcao que conta os pilotos com mais de zero pontos
contarPilotosComPontos :: [Piloto] -> [Resultado] -> Int
contarPilotosComPontos pilotos resultados =
    length (filter (\p -> obterPontos (idPiloto p) resultados > 0) pilotos)


-- (5) Funcao para procurar piloto por ID
procurarPiloto :: PilotoId -> [Piloto] -> Maybe Piloto
procurarPiloto _ [] = Nothing
procurarPiloto pid (x:xs)
    | idPiloto x == pid = Just x
    | otherwise = procurarPiloto pid xs

-- (6) Funcao para contar pilotos de uma determinada nacionalidade
contarPilotosNacionalidade :: String -> [Piloto] -> Int
contarPilotosNacionalidade pais pilotos =
    length (filter ((== pais) . nacionalidade) pilotos)
    




---------------------------------------------------------------------------------------


--Funcoes relativas ao tipo Equipa (4)


-- (7) Funcao que devolve o numero de equipas
contarEquipas :: [Equipa] -> Int
contarEquipas = length

-- (8) Funcao que calcula os pontos totais das equipas
totalPontosEquipas :: [Equipa] -> [Resultado] -> Int
totalPontosEquipas equipas resultados =
    sum (map (\e ->
        sum (map (\pid -> obterPontos pid resultados) (pilotosEquipa e))
        ) equipas)


-- (9) Funcao que conta as equipas de um determinado pais
contarEquipasPais :: String -> [Equipa] -> Int
contarEquipasPais pais equipas =
    length (filter ((== pais) . paisEquipa) equipas)


-- (10) Funcao para procurar equipa por ID
procurarEquipa :: EquipaId -> [Equipa] -> Maybe Equipa
procurarEquipa _ [] = Nothing
procurarEquipa eid (x:xs)
    | idEquipa x == eid = Just x
    | otherwise = procurarEquipa eid xs




-----------------------------------------------------------------------------


--Funcoes relativas ao tipo Corrida (3)


-- (11) Funcao que devolve o numero de corridas
contarCorridas :: [Corrida] -> Int
contarCorridas = length


-- (12) Funcao que conta as corridas de um determinado pais
contarCorridasPais :: String -> [Corrida] -> Int
contarCorridasPais pais corridas =
    length (filter ((== pais) . paisCorrida) corridas)

-- (13) Funcao para procurar corrida por ID
procurarCorrida :: CorridaId -> [Corrida] -> Maybe Corrida
procurarCorrida _ [] = Nothing
procurarCorrida cid (x:xs)
    | idCorrida x == cid = Just x
    | otherwise = procurarCorrida cid xs




------------------------------------------------------------------------------


--Funcoes relativas ao tipo Resultado (6)


-- (14) Funcao que calcula os pontos totais de todos os pilotos
totalPontosPilotos :: [Piloto] -> [Resultado] -> Int
totalPontosPilotos pilotos resultados =
    sum (map (\p -> obterPontos (idPiloto p) resultados) pilotos)


-- (15) Funcao que devolve o numero de resultados
contarResultados :: [Resultado] -> Int
contarResultados = length


-- (16) Funcao que calcula os pontos totais dos resultados
totalPontosResultados :: [Resultado] -> Int
totalPontosResultados resultados =
    sum (map pontosObtidos resultados)

-- (17) Funcao que conta as vitorias de um piloto
contarVitorias :: PilotoId -> [Resultado] -> Int
contarVitorias pid resultados =
    length (filter (\r ->
        pilotoResultado r == pid && posicaoFinal r == 1
        ) resultados)


-- (18) Funcao que conta os podios de um piloto
contarPodios :: PilotoId -> [Resultado] -> Int
contarPodios pid resultados =
    length (filter (\r ->
        pilotoResultado r == pid && posicaoFinal r >= 1 && posicaoFinal r <= 3
        ) resultados)


-- (19) Funcao que conta o numero de corridas de um piloto
contarCorridasPiloto :: PilotoId -> [Resultado] -> Int
contarCorridasPiloto pid resultados =
    length (filter ((== pid) . pilotoResultado) resultados)



------------------------------------------------------------------------------

-- 2 - FUNÇÕES CHAVE:


-- (1) Funções que calculam média de pontos por corrida de pilotos e equipas

--Pilotos / (n20) 
mediaPontosPiloto :: PilotoId -> [Resultado] -> Maybe Double
mediaPontosPiloto pid resultados
    | corridas == 0 = Nothing
    | otherwise =
        Just (fromIntegral (obterPontos pid resultados) / fromIntegral corridas)
    where
        corridas = contarCorridasPiloto pid resultados


--Equipas / (n21)
mediaPontosEquipa :: EquipaId -> [Equipa] -> [Resultado] -> Maybe Double
mediaPontosEquipa eid equipas resultados =
    case procurarEquipa eid equipas of
        Nothing -> Nothing
        Just equipa
            | corridas == 0 -> Nothing
            | otherwise ->
                Just (fromIntegral pontos / fromIntegral corridas)
            where
                pontos = sum (map (\pid -> obterPontos pid resultados) (pilotosEquipa equipa))
                corridas = length (filter (\r -> pilotoResultado r `elem` pilotosEquipa equipa) resultados)







-- (2) Funções que apresentam todos os resultados de piloto e equipas

--Pilotos / (n22)
resultadosPiloto :: PilotoId -> [Resultado] -> [Resultado]
resultadosPiloto pid resultados =
    filter ((== pid) . pilotoResultado) resultados


--Equipas / (n23)
resultadosEquipa :: EquipaId -> [Equipa] -> [Resultado] -> Maybe [Resultado]
resultadosEquipa eid equipas resultados =
    case procurarEquipa eid equipas of
        Nothing -> Nothing
        Just equipa ->
            Just (filter (\r ->
                pilotoResultado r `elem` pilotosEquipa equipa
                ) resultados)







-- (3) Funções que apresentam tabela de classificação de pilotos e equipas

-- Contar o numero de vezes que uma classificacao foi alcancada para efeitos de desempate
criterioDesempate :: [Resultado] -> [Int]
criterioDesempate resultados =
    map contarPosicao [1..maximoPosicao]
    where
        maximoPosicao = maximum (0 : map posicaoFinal resultados)

        contarPosicao posicao =
            length (filter (\r ->
                posicaoFinal r == posicao &&
                estadoResultado r /= Desqualificado
                ) resultados)



--Pilotos / (n24)
classificacaoPilotos :: [Piloto] -> [Resultado] -> [(Piloto, Int)]
classificacaoPilotos pilotos resultados =
    map (\(p, pontos, _) -> (p, pontos)) $
        sortOn (\(_, pontos, desempate) ->
            (negate pontos, map negate desempate)) $
                map (\p ->
                    let resultadosPiloto =
                            filter (\r ->
                                pilotoResultado r == idPiloto p
                                ) resultados
                    in
                        (p,
                         obterPontos (idPiloto p) resultados,
                         criterioDesempate resultadosPiloto)
                    ) pilotos



--Equipas / (n25)
-- Equipas / (n25)
classificacaoEquipas :: [Equipa] -> [Resultado] -> [(Equipa, Int)]
classificacaoEquipas equipas resultados =
    map (\(e, pontos, _) -> (e, pontos)) $
        sortOn (\(_, pontos, desempate) ->
            (negate pontos, map negate desempate)) $
                map (\e ->
                    let resultadosEquipa =
                            filter (\r ->
                                pilotoResultado r `elem` pilotosEquipa e
                                ) resultados
                    in
                        (e,
                         sum (map (\pid ->
                             obterPontos pid resultados
                             ) (pilotosEquipa e)),
                         criterioDesempate resultadosEquipa)
                    ) equipas


