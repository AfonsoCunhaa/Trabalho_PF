
module DisplayDom where

import Model

import Domain

import Data.List (sortOn)


-- Módulo para melhorar a apresentação das informações de saída, tornando-as mais legíveis e compreensíveis para o utilizador.
-- Cada função deste módulo pode chamar uma ou mais funções do Domain, organizando todos os dados num output mais organizado.
-- Contém 18 funções, produzidas tendo em conta o que queremos para o final do trabalho

---------------------------------------------------------------------------------------

--Organização do ficheiro:
--       1 - ELEMENTOS GERAIS
--             1.1 - Função para cabeçalho
--             1.2 -  ...   para registo bem sucedido
--       2 - PILOTOS
--             2.1 - Função para mostrar resultados
--             2.2 -  ...   para mostrar média de pontos
--             2.3 -  ...   para mostrar total de pontos
--             2.4 -  ...   para mostrar vitórias e pódios
--       3 - EQUIPAS
--             3.1 - Função para mostrar resultados da equipa
--             3.2 -  ...   para mostrar média de pontos da equipa
--             3.3 -  ...   para mostrar pilotos
--             3.4 -  ...   para mostrar total de pontos
--       4 - CLASSIFICACOES
--             4.1 - Função para mostrar cassificação de pilotos 
--             4.2 -  ...   para mostrar classsificação de equipas
--       5 - CORRIDAS
--             5.1 - Função para mostrar calendário de corridas
--             5.2 -  ...   para mostrar informações de uma corrida
--             5.3 -  ...   para mostrar classificações de uma corrida
--             5.4 -  ...   para mostrar 
--             5.5 -  ...   para mostrar corridas de um país
--             5.6 -  ...   para mostrar total de corridas

---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------









--INÍCIO

-- 1. - ELEMENTOS GERAIS
--------------------------------------------------------------------------------------------------------------------------------


-- (1.1) Funcao para apresentar um cabecalho
mostrarCabecalho :: String -> IO ()
mostrarCabecalho titulo = do
    putStrLn ""
    putStrLn "=========================================="
    putStrLn ("          " ++ titulo)
    putStrLn "=========================================="
    putStrLn ""



-- (1.2) Funcao para apresentar uma mensagem de registo efetuado com sucesso
mostrarMensagem :: String -> IO ()
mostrarMensagem mensagem = do
    putStrLn ("[INFO] " ++ mensagem)





--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------











-- 2. PILOTOS
--------------------------------------------------------------------------------------------------------------------------------




-- (2.1) Mostrar resultados do piloto
mostrarResultadosPiloto :: PilotoId -> [Corrida] -> [Resultado] -> IO ()
mostrarResultadosPiloto pid corridas resultados = do
    putStrLn "\n========== RESULTADOS DO PILOTO =========="

    let lista = resultadosPiloto pid resultados

    if null lista
        then putStrLn "Não existem resultados para este piloto."
        else mapM_ mostrarResultado lista

    putStrLn "=========================================="
    where
        mostrarResultado r =
            case procurarCorrida (corridaResultado r) corridas of
                Just corrida -> do
                    putStrLn ("\n" ++ nomeCorrida corrida)
                    putStrLn ("Posição: " ++ show (posicaoFinal r) ++
                        " | Pontos: " ++ show (pontosObtidos r) ++
                        " | Estado: " ++ show (estadoResultado r))

                Nothing ->
                    putStrLn ("Corrida " ++ show (corridaResultado r) ++
                        " | Dados da corrida não encontrados")





--(2.2) Função que mostra média de pontos por corrida
mostrarMediaPontosPiloto :: PilotoId -> [Piloto] -> [Resultado] -> IO ()
mostrarMediaPontosPiloto pid pilotos resultados = do
    putStrLn "\n========== MÉDIA DE PONTOS DO PILOTO =========="

    case procurarPiloto pid pilotos of
        Nothing ->
            putStrLn "Piloto não encontrado."

        Just piloto ->
            case mediaPontosPiloto pid resultados of
                Nothing ->
                    putStrLn ("O piloto " ++ nomePiloto piloto ++
                        " ainda não tem resultados.")

                Just media ->
                    putStrLn ("Piloto: " ++ nomePiloto piloto ++
                        " | Média: " ++ show media ++ " pontos por corrida")

    putStrLn "================================================"





-- (2.3) Funcao para apresentar o total de pontos de um piloto
mostrarPontosPiloto :: PilotoId -> [Piloto] -> [Resultado] -> IO ()
mostrarPontosPiloto pid pilotos resultados = do
    putStrLn "\n========== PONTUAÇÃO DO PILOTO =========="

    case procurarPiloto pid pilotos of
        Nothing ->
            putStrLn "Piloto não encontrado."

        Just piloto ->
            putStrLn ("Piloto: " ++ nomePiloto piloto ++
                " | Total de pontos: " ++ show (obterPontos pid resultados))

    putStrLn "=========================================="





-- (2.4) Funcao para apresentar vitorias e podios de um piloto
mostrarEstatisticasPiloto :: PilotoId -> [Piloto] -> [Resultado] -> IO ()
mostrarEstatisticasPiloto pid pilotos resultados = do
    putStrLn "\n========== ESTATÍSTICAS DO PILOTO =========="

    case procurarPiloto pid pilotos of
        Nothing ->
            putStrLn "Piloto não encontrado."

        Just piloto -> do
            putStrLn ("Piloto: " ++ nomePiloto piloto)
            putStrLn ("Vitórias: " ++ show (contarVitorias pid resultados))
            putStrLn ("Pódios: " ++ show (contarPodios pid resultados))

    putStrLn "============================================"



--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------












-- 3. EQUIPAS
--------------------------------------------------------------------------------------------------------------------------------




-- (3.1) Funcao para apresentar os resultados de uma equipa
mostrarResultadosEquipa :: EquipaId -> [Equipa] -> [Corrida] -> [Resultado] -> IO ()
mostrarResultadosEquipa eid equipas corridas resultados = do
    putStrLn "\n========== RESULTADOS DA EQUIPA =========="

    case resultadosEquipa eid equipas resultados of
        Nothing ->
            putStrLn "Equipa não encontrada."

        Just [] ->
            putStrLn "Esta equipa ainda não tem resultados."

        Just lista -> do
            case procurarEquipa eid equipas of
                Just equipa ->
                    putStrLn ("Equipa: " ++ nomeEquipa equipa)
                Nothing ->
                    return ()

            mapM_ mostrarResultado lista

    putStrLn "=========================================="
    where
        mostrarResultado r = do
            let nome =
                    case procurarCorrida (corridaResultado r) corridas of
                        Just corrida -> nomeCorrida corrida
                        Nothing -> "Corrida " ++ show (corridaResultado r)

            putStrLn ("\n" ++ nome)
            putStrLn ("Piloto ID: " ++ show (pilotoResultado r) ++
                " | Posição: " ++ show (posicaoFinal r) ++
                " | Pontos: " ++ show (pontosObtidos r) ++
                " | Estado: " ++ show (estadoResultado r))





-- (3.2) Funcao para apresentar a media de pontos de uma equipa
mostrarMediaPontosEquipa :: EquipaId -> [Equipa] -> [Resultado] -> IO ()
mostrarMediaPontosEquipa eid equipas resultados = do
    putStrLn "\n========== MÉDIA DE PONTOS DA EQUIPA =========="

    case procurarEquipa eid equipas of
        Nothing ->
            putStrLn "Equipa não encontrada."

        Just equipa ->
            case mediaPontosEquipa eid equipas resultados of
                Nothing ->
                    putStrLn ("A equipa " ++ nomeEquipa equipa ++
                        " ainda não tem resultados.")

                Just media ->
                    putStrLn ("Equipa: " ++ nomeEquipa equipa ++
                        " | Média: " ++ show media ++ " pontos por participação")

    putStrLn "================================================"





-- (3.3) Funcao para apresentar os pilotos de uma equipa
mostrarPilotosEquipa :: EquipaId -> [Equipa] -> [Piloto] -> IO ()
mostrarPilotosEquipa eid equipas pilotos = do
    putStrLn "\n========== PILOTOS DA EQUIPA =========="

    case procurarEquipa eid equipas of
        Nothing ->
            putStrLn "Equipa não encontrada."

        Just equipa -> do
            putStrLn ("Equipa: " ++ nomeEquipa equipa)

            mapM_ mostrarPiloto (pilotosEquipa equipa)

    putStrLn "======================================="
    where
        mostrarPiloto pid =
            case procurarPiloto pid pilotos of
                Just piloto ->
                    putStrLn (nomePiloto piloto ++
                        " | Número: " ++ show (numeroPiloto piloto))

                Nothing ->
                    putStrLn ("Piloto ID " ++ show pid ++ " não encontrado.")





-- (3.4) Funcao para apresentar a pontuacao total de uma equipa
mostrarPontosEquipa :: EquipaId -> [Equipa] -> [Resultado] -> IO ()
mostrarPontosEquipa eid equipas resultados = do
    putStrLn "\n========== PONTUAÇÃO DA EQUIPA =========="

    case procurarEquipa eid equipas of
        Nothing ->
            putStrLn "Equipa não encontrada."

        Just equipa ->
            putStrLn ("Equipa: " ++ nomeEquipa equipa ++
                " | Total de pontos: " ++
                show (sum (map (\pid -> obterPontos pid resultados)
                    (pilotosEquipa equipa))))

    putStrLn "========================================="




--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------












-- 4. CLASSIFICACOES
--------------------------------------------------------------------------------------------------------------------------------

-- (4.1) Mostrar classificacao de pilotos
mostrarClassificacaoPilotos :: [Piloto] -> [Resultado] -> IO ()
mostrarClassificacaoPilotos pilotos resultados = do
    putStrLn "\n========== CLASSIFICAÇÃO DE PILOTOS =========="
    let classificacao = classificacaoPilotos pilotos resultados
    mapM_ mostrarPiloto (zip [1..] classificacao)
    putStrLn "==============================================="
        where
        mostrarPiloto (posicao, (piloto, pontos)) =
            putStrLn (show posicao ++ ". " ++ nomePiloto piloto ++
                " - " ++ show pontos ++ " " ++
                if pontos == 1 then "ponto" else "pontos")



-- (4.2) Mostrar classificacao de equipas
mostrarClassificacaoEquipas :: [Equipa] -> [Resultado] -> IO ()
mostrarClassificacaoEquipas equipas resultados = do
    putStrLn "\n========== CLASSIFICAÇÃO DE EQUIPAS =========="
    let classificacao = classificacaoEquipas equipas resultados
    mapM_ mostrarEquipa (zip [1..] classificacao)
    putStrLn "================================================"
        where
        mostrarEquipa (posicao, (equipa, pontos)) =
            putStrLn (show posicao ++ ". " ++ nomeEquipa equipa ++
                " - " ++ show pontos ++ " " ++
                if pontos == 1 then "ponto" else "pontos")





--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------










-- 5. CORRIDAS
--------------------------------------------------------------------------------------------------------------------------------

-- (5.1) Funcao para apresentar o calendario de corridas
mostrarCalendario :: [Corrida] -> IO ()
mostrarCalendario corridas = do
    putStrLn "\n========== CALENDÁRIO DA EPOCA =========="

    let calendario = sortOn numeroRonda corridas

    mapM_ mostrarCorrida calendario

    putStrLn "========================================="
    where
        mostrarCorrida corrida =
            putStrLn (show (numeroRonda corrida) ++ ". " ++
                nomeCorrida corrida ++
                " | Circuito: " ++ circuito corrida ++
                " | País: " ++ paisCorrida corrida)




-- (5.2) Funcao para apresentar informacoes de uma corrida
mostrarInformacoesCorrida :: CorridaId -> [Corrida] -> IO ()
mostrarInformacoesCorrida cid corridas = do
    putStrLn "\n========== INFORMAÇÕES DA CORRIDA =========="

    case procurarCorrida cid corridas of
        Nothing ->
            putStrLn "Corrida não encontrada."

        Just corrida -> do
            putStrLn ("Nome: " ++ nomeCorrida corrida)
            putStrLn ("Circuito: " ++ circuito corrida)
            putStrLn ("País: " ++ paisCorrida corrida)
            putStrLn ("Ronda: " ++ show (numeroRonda corrida))

    putStrLn "============================================"





-- (5.3) Funcao para apresentar a classificacao de uma corrida
mostrarClassificacaoCorrida :: CorridaId -> [Corrida] -> [Piloto] -> [Resultado] -> IO ()
mostrarClassificacaoCorrida cid corridas pilotos resultados = do
    putStrLn "\n========== CLASSIFICAÇÃO DA CORRIDA =========="

    case procurarCorrida cid corridas of
        Nothing ->
            putStrLn "Corrida não encontrada."

        Just corrida -> do
            putStrLn ("Grande Prémio: " ++ nomeCorrida corrida)

            let classificacao = sortOn posicaoFinal
                    (filter ((== cid) . corridaResultado) resultados)

            if null classificacao
                then putStrLn "Ainda não existem resultados registados."
                else mapM_ mostrarResultado classificacao

    putStrLn "==============================================="
    where
        mostrarResultado r =
            case procurarPiloto (pilotoResultado r) pilotos of
                Just piloto ->
                    putStrLn (show (posicaoFinal r) ++ ". " ++
                        nomePiloto piloto ++
                        " | " ++ show (pontosObtidos r) ++ " pontos" ++
                        " | " ++ show (estadoResultado r))

                Nothing ->
                    putStrLn (show (posicaoFinal r) ++
                        ". Piloto ID " ++ show (pilotoResultado r) ++
                        " não encontrado")





-- (5.4) Funcao para apresentar os vencedores das corridas
mostrarVencedoresCorridas :: [Corrida] -> [Piloto] -> [Resultado] -> IO ()
mostrarVencedoresCorridas corridas pilotos resultados = do
    putStrLn "\n========== VENCEDORES DAS CORRIDAS =========="

    mapM_ mostrarVencedor (sortOn numeroRonda corridas)

    putStrLn "=============================================="
    where
        mostrarVencedor corrida =
            case filter (\r ->
                corridaResultado r == idCorrida corrida &&
                posicaoFinal r == 1
                ) resultados of

                [] ->
                    return ()

                (r:_) ->
                    case procurarPiloto (pilotoResultado r) pilotos of
                        Just piloto ->
                            putStrLn (nomeCorrida corrida ++
                                " | Vencedor: " ++ nomePiloto piloto)

                        Nothing ->
                            putStrLn (nomeCorrida corrida ++
                                " | Vencedor: Piloto não encontrado")





-- (5.5) Funcao para apresentar corridas de um pais
mostrarCorridasPais :: String -> [Corrida] -> IO ()
mostrarCorridasPais pais corridas = do
    putStrLn "\n========== CORRIDAS POR PAÍS =========="

    let lista = filter ((== pais) . paisCorrida) corridas

    if null lista
        then putStrLn "Não existem corridas registadas nesse país."
        else mapM_ mostrarCorrida (sortOn numeroRonda lista)

    putStrLn "========================================"
    where
        mostrarCorrida corrida =
            putStrLn (show (numeroRonda corrida) ++ ". " ++
                nomeCorrida corrida ++
                " | Circuito: " ++ circuito corrida)





-- (5.6) Funcao para apresentar o numero total de corridas
mostrarTotalCorridas :: [Corrida] -> IO ()
mostrarTotalCorridas corridas = do
    putStrLn "\n========== TOTAL DE CORRIDAS =========="
    putStrLn ("Número de corridas: " ++ show (contarCorridas corridas))
    putStrLn "========================================"




--------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------
