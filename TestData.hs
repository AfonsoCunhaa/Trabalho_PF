
module TestData where

import Model


--   Estes dados de teste foram reformulados para a 2ª etapa e contêm agora 22 pilotos distribuídos por 11 equipas.
--   As corridas são agora 6 tal como o respetivo resultado.
--   A parte dos resultados está bastante extensa, mas no futuro é possível a criação de um gerador de resultados.
---------------------------------------------------------------------------------------

--Nota Base: este ficheiro podem vir a sofrer alterações com o desenrolar das fases do projeto.

---------------------------------------------------------------------------------------



-- Pilotos de teste
pilotosTeste :: [Piloto]
pilotosTeste =
 [ Piloto 1 "Lando Norris" "Reino Unido" 1
    , Piloto 2 "Oscar Piastri" "Austrália" 81
    , Piloto 3 "George Russell" "Reino Unido" 63
    , Piloto 4 "Kimi Antonelli" "Itália" 12
    , Piloto 5 "Max Verstappen" "Países Baixos" 3
    , Piloto 6 "Isack Hadjar" "França" 6
    , Piloto 7 "Charles Leclerc" "Mónaco" 16
    , Piloto 8 "Lewis Hamilton" "Reino Unido" 44
    , Piloto 9 "Alexander Albon" "Tailândia" 23
    , Piloto 10 "Carlos Sainz" "Espanha" 55
    , Piloto 11 "Liam Lawson" "Nova Zelândia" 30
    , Piloto 12 "Arvid Lindblad" "Reino Unido" 41
    , Piloto 13 "Pierre Gasly" "França" 10
    , Piloto 14 "Franco Colapinto" "Argentina" 43
    , Piloto 15 "Oliver Bearman" "Reino Unido" 87
    , Piloto 16 "Rafael Camara" "Brasil" 51
    , Piloto 17 "Nico Hulkenberg" "Alemanha" 27
    , Piloto 18 "Gabriel Bortoleto" "Brasil" 5
    , Piloto 19 "Fernando Alonso" "Espanha" 14
    , Piloto 20 "Lance Stroll" "Canadá" 18
    , Piloto 21 "Sergio Perez" "México" 11
    , Piloto 22 "Valtteri Bottas" "Finlândia" 77
    ]





-- Equipas de teste
equipasTeste :: [Equipa]
equipasTeste =
     [ Equipa 1 "McLaren" "Reino Unido" [1, 2]
    , Equipa 2 "Mercedes" "Alemanha" [3, 4]
    , Equipa 3 "Red Bull" "Áustria" [5, 6]
    , Equipa 4 "Ferrari" "Itália" [7, 8]
    , Equipa 5 "Williams" "Reino Unido" [9, 10]
    , Equipa 6 "Racing Bulls" "Itália" [11, 12]
    , Equipa 7 "Alpine" "França" [13, 14]
    , Equipa 8 "Haas" "Estados Unidos" [15, 16]
    , Equipa 9 "Audi" "Alemanha" [17, 18]
    , Equipa 10 "Aston Martin" "Reino Unido" [19, 20]
    , Equipa 11 "Cadillac" "Estados Unidos" [21, 22]
    ]



-- Corridas de teste
corridasTeste :: [Corrida]
corridasTeste =
    [
        Corrida 1 "Grande Prémio da Austrália" "Albert Park" "Austrália" 1,
        Corrida 2 "Grande Prémio da China" "Shanghai International Circuit" "China" 2,
        Corrida 3 "Grande Prémio do Japão" "Suzuka" "Japão" 3,
        Corrida 4 "Grande Prémio de Miami" "Miami International Autodrome" "Estados Unidos" 4,
        Corrida 5 "Grande Prémio do Canadá" "Circuit Gilles-Villeneuve" "Canadá" 5,
        Corrida 6 "Grande Prémio dos Estados Unidos" "Circuit of The Americas" "Estados Unidos" 6
    ]







-- Resultados de teste
-- Ordem dos argumentos: Resultado PilotoId CorridaId Posição Pontos Estado

resultadosTeste :: [Resultado]
resultadosTeste =
    [

    -- CORRIDA 1 - AUSTRÁLIA

    Resultado 1 1 1 25 Terminou,
    Resultado 2 1 2 18 Terminou,
    Resultado 3 1 3 15 Terminou,
    Resultado 4 1 4 12 Terminou,
    Resultado 5 1 5 10 Terminou,
    Resultado 6 1 6 8 Terminou,
    Resultado 7 1 7 6 Terminou,
    Resultado 8 1 8 4 Terminou,
    Resultado 9 1 9 2 Terminou,
    Resultado 10 1 10 1 Terminou,
    Resultado 11 1 11 0 Terminou,
    Resultado 12 1 12 0 Terminou,
    Resultado 13 1 13 0 Terminou,
    Resultado 14 1 14 0 Terminou,
    Resultado 15 1 15 0 Terminou,
    Resultado 16 1 16 0 Terminou,
    Resultado 17 1 17 0 Terminou,
    Resultado 18 1 18 0 Terminou,
    Resultado 19 1 19 0 Terminou,
    Resultado 20 1 20 0 Terminou,
    Resultado 21 1 21 0 Terminou,
    Resultado 22 1 22 0 Terminou,

    -- CORRIDA 2 - CHINA

    Resultado 2 2 1 25 Terminou,
    Resultado 3 2 2 18 Terminou,
    Resultado 4 2 3 15 Terminou,
    Resultado 5 2 4 12 Terminou,
    Resultado 6 2 5 10 Terminou,
    Resultado 7 2 6 8 Terminou,
    Resultado 8 2 7 0 Abandonou,
    Resultado 9 2 8 4 Terminou,
    Resultado 10 2 9 2 Terminou,
    Resultado 11 2 10 1 Terminou,
    Resultado 12 2 11 0 Terminou,
    Resultado 13 2 12 0 Terminou,
    Resultado 14 2 13 0 Terminou,
    Resultado 15 2 14 0 Terminou,
    Resultado 16 2 15 0 Terminou,
    Resultado 17 2 16 0 Terminou,
    Resultado 18 2 17 0 Terminou,
    Resultado 19 2 18 0 Terminou,
    Resultado 20 2 19 0 Terminou,
    Resultado 21 2 20 0 Terminou,
    Resultado 22 2 21 0 Terminou,
    Resultado 1 2 22 0 Terminou,

    -- CORRIDA 3 - JAPãO

    Resultado 3 3 1 25 Terminou,
    Resultado 4 3 2 18 Terminou,
    Resultado 5 3 3 15 Terminou,
    Resultado 6 3 4 12 Terminou,
    Resultado 7 3 5 10 Terminou,
    Resultado 8 3 6 8 Terminou,
    Resultado 9 3 7 6 Terminou,
    Resultado 10 3 8 4 Terminou,
    Resultado 11 3 9 2 Terminou,
    Resultado 12 3 10 1 Terminou,
    Resultado 13 3 11 0 Terminou,
    Resultado 14 3 12 0 Desqualificado,
    Resultado 15 3 13 0 Terminou,
    Resultado 16 3 14 0 Terminou,
    Resultado 17 3 15 0 Terminou,
    Resultado 18 3 16 0 Terminou,
    Resultado 19 3 17 0 Terminou,
    Resultado 20 3 18 0 Terminou,
    Resultado 21 3 19 0 Terminou,
    Resultado 22 3 20 0 Terminou,
    Resultado 1 3 21 0 Terminou,
    Resultado 2 3 22 0 Terminou,

    -- CORRIDA 4 - MIAMI

    Resultado 4 4 1 25 Terminou,
    Resultado 5 4 2 18 Terminou,
    Resultado 6 4 3 15 Terminou,
    Resultado 7 4 4 12 Terminou,
    Resultado 8 4 5 10 Terminou,
    Resultado 9 4 6 8 Terminou,
    Resultado 10 4 7 6 Terminou,
    Resultado 11 4 8 4 Terminou,
    Resultado 12 4 9 2 Terminou,
    Resultado 13 4 10 1 Terminou,
    Resultado 14 4 11 0 Terminou,
    Resultado 15 4 12 0 Terminou,
    Resultado 16 4 13 0 Terminou,
    Resultado 17 4 14 0 Terminou,
    Resultado 18 4 15 0 Terminou,
    Resultado 19 4 16 0 Terminou,
    Resultado 20 4 17 0 Terminou,
    Resultado 21 4 18 0 Terminou,
    Resultado 22 4 19 0 Terminou,
    Resultado 1 4 20 0 Terminou,
    Resultado 2 4 21 0 Terminou,
    Resultado 3 4 22 0 Terminou,

    -- CORRIDA 5 - CANADÁ

    Resultado 5 5 1 25 Terminou,
    Resultado 6 5 2 18 Terminou,
    Resultado 7 5 3 15 Terminou,
    Resultado 8 5 4 12 Terminou,
    Resultado 9 5 5 10 Terminou,
    Resultado 10 5 6 8 Terminou,
    Resultado 11 5 7 6 Terminou,
    Resultado 12 5 8 4 Terminou,
    Resultado 13 5 9 2 Terminou,
    Resultado 14 5 10 1 Terminou,
    Resultado 15 5 11 0 Terminou,
    Resultado 16 5 12 0 Terminou,
    Resultado 17 5 13 0 Terminou,
    Resultado 18 5 14 0 Terminou,
    Resultado 19 5 15 0 Terminou,
    Resultado 20 5 16 0 Terminou,
    Resultado 21 5 17 0 Terminou,
    Resultado 22 5 18 0 Terminou,
    Resultado 1 5 19 0 Terminou,
    Resultado 2 5 20 0 Terminou,
    Resultado 3 5 21 0 Abandonou,
    Resultado 4 5 22 0 Terminou,

    -- CORRIDA 6 - ESTADOS UNIDOS (AUSTIN)

    Resultado 6 6 1 25 Terminou,
    Resultado 7 6 2 18 Terminou,
    Resultado 8 6 3 15 Terminou,
    Resultado 9 6 4 12 Terminou,
    Resultado 10 6 5 10 Terminou,
    Resultado 11 6 6 8 Terminou,
    Resultado 12 6 7 6 Terminou,
    Resultado 13 6 8 4 Terminou,
    Resultado 14 6 9 2 Terminou,
    Resultado 15 6 10 1 Terminou,
    Resultado 16 6 11 0 Terminou,
    Resultado 17 6 12 0 Terminou,
    Resultado 18 6 13 0 Terminou,
    Resultado 19 6 14 0 Terminou,
    Resultado 20 6 15 0 Terminou,
    Resultado 21 6 16 0 Terminou,
    Resultado 22 6 17 0 Terminou,
    Resultado 1 6 18 0 Terminou,
    Resultado 2 6 19 0 Terminou,
    Resultado 3 6 20 0 Terminou,
    Resultado 4 6 21 0 Terminou,
    Resultado 5 6 22 0 Terminou

    ]

    
