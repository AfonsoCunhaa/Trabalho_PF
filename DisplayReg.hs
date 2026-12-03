
module DisplayReg where

import Model

import Registration


-- Módulo para melhorar a apresentação das informações de saída, exclusivamente dos registos

---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------

-- (1) Mostrar resultado do registo de um piloto
mostrarRegistoPiloto :: Either String [Piloto] -> IO ()
mostrarRegistoPiloto resultado = do
    putStrLn "\n========== REGISTO DE PILOTO ==========\n"

    case resultado of
        Left erro ->
            putStrLn ("Erro: " ++ erro)

        Right _ ->
            putStrLn "Piloto registado com sucesso!"

    putStrLn "\n======================================="



-- (2) Mostrar resultado do registo de uma equipa
mostrarRegistoEquipa :: Either String [Equipa] -> IO ()
mostrarRegistoEquipa resultado = do
    putStrLn "\n========== REGISTO DE EQUIPA ==========\n"

    case resultado of
        Left erro ->
            putStrLn ("Erro: " ++ erro)

        Right _ ->
            putStrLn "Equipa registada com sucesso!"

    putStrLn "\n======================================="



-- (3) Mostrar resultado do registo de uma corrida
mostrarRegistoCorrida :: Either String [Corrida] -> IO ()
mostrarRegistoCorrida resultado = do
    putStrLn "\n========== REGISTO DE CORRIDA ==========\n"

    case resultado of
        Left erro ->
            putStrLn ("Erro: " ++ erro)

        Right _ ->
            putStrLn "Corrida registada com sucesso!"

    putStrLn "\n========================================"



-- (4) Mostrar resultado do registo de um resultado
mostrarRegistoResultado :: Either String [Resultado] -> IO ()
mostrarRegistoResultado resultado = do
    putStrLn "\n========== REGISTO DE RESULTADO ==========\n"

    case resultado of
        Left erro ->
            putStrLn ("Erro: " ++ erro)

        Right _ ->
            putStrLn "Resultado registado com sucesso!"

    putStrLn "\n=========================================="


