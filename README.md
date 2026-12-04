
PROJETO DE GESTÃO DE UMA ÉPOCA DE FÓRMULA 1

------------------------------------------------------------------------------------------

1. Descrição

Este projeto consiste no desenvolvimento de uma aplicação em Haskell para a gestão de uma época de Fórmula 1.

O sistema permite representar pilotos, equipas, corridas e resultados, bem como realizar operações relacionadas com pontos, classificações, estatísticas e registo de novos elementos.


------------------------------------------------------------------------------------------

2. Estrutura do projeto

- Model.hs        - Define os tipos de dados fundamentais do projeto: Piloto, Equipa, Corrida, Resultado e ainda EstadoCorrida.

- Domain.hs       - Contém as funções puras responsáveis por operações e regras, como é exemplo o cálculos de pontos, estatísticas ou classificações.

- TestData.hs     - Contém um conjunto de dados iniciais para demonstrar e testar as funcionalidades do projeto.

- Registration.hs - Contém as funções de registo de pilotos, equipas, corridas e resultados, tal como a sua validação.

- DisplayDom.hs   - apresentação de informação do domínio.

- DisplayReg.hs   - apresentação dos resultados dos registos.


------------------------------------------------------------------------------------------

3. Dados de teste

O projeto inclui um conjunto de dados de teste composto por:

- 22 pilotos;
- 11 equipas;
- 6 corridas;
- 132 resultados.

As corridas incluem os Grandes Prémios realizados na Austrália, China, Japão, Miami, Canadá e Estados Unidos.

Os dados permitem testar diferentes situações, incluindo vitórias, pódios, abandonos e desqualificações.


------------------------------------------------------------------------------------------

4. Tecnologias utilizadas

- Linguagem de programação: Haskell
- Compilador: GHC
- Ambiente interativo: GHCi
- Controlo de versões: Git e GitHub


------------------------------------------------------------------------------------------

5. Compilação

- É necessário ter o compilador GHC instalado.
Para verificar se todos os módulos compilam corretamente, executar no terminal, ainda ANTES DE ENTRAR NO GHCI:

      ghc -fno-code Model.hs Domain.hs TestData.hs Registration.hs DisplayDom.hs DisplayReg.hs

------------------------------------------------------------------------------------------

6. Execução e testes

Para carregar todos os módulos, já no GHCi:

    :load Model.hs Domain.hs TestData.hs Registration.hs DisplayDom.hs DisplayReg.hs


Para disponibilizar as funções e os dados de teste:

    :module + Domain TestData Registration DisplayDom DisplayReg




É possível testar as funcionalidades utilizando os dados definidos em "TestData.hs".

Alguns exemplos:

 1. Informação geral:
    
        mostrarCabecalho "GESTÃO DE FORMULA 1"
    
        mostrarCalendario corridasTeste

        mostrarTotalCorridas corridasTeste





 3. Pilotos e equipas:
    
        mostrarResultadosPiloto 1 corridasTeste resultadosTeste
    
        mostrarEstatisticasPiloto 1 pilotosTeste resultadosTeste

        mostrarPontosPiloto 1 pilotosTeste resultadosTeste

        mostrarPilotosEquipa 1 equipasTeste pilotosTeste

        mostrarPontosEquipa 1 equipasTeste resultadosTeste





 4. Classificações e corridas:
      
        mostrarClassificacaoPilotos pilotosTeste resultadosTeste

        mostrarClassificacaoEquipas equipasTeste resultadosTeste

        mostrarClassificacaoCorrida 1 corridasTeste pilotosTeste resultadosTeste

        mostrarVencedoresCorridas corridasTeste pilotosTeste resultadosTeste
 




 5. Registo de elementos:

6. 4. Registo de elementos:

Piloto:
   
    mostrarRegistoPiloto (registarPiloto (Piloto 23 "Novo Piloto" "Portugal" 99) pilotosTeste)


Equipa:

    mostrarRegistoEquipa (registarEquipa (Equipa 12 "Nova Equipa" "Portugal" [23,24]) (pilotosTeste ++ [Piloto 23 "Novo Piloto" "Portugal" 99, Piloto 24 "Outro Piloto" "Portugal" 98]) equipasTeste)


Corrida:
   
    mostrarRegistoCorrida (registarCorrida (Corrida 7 "Grande Prémio de Portugal" "Portimão" "Portugal" 7) corridasTeste)


Resultado:
  
    mostrarRegistoResultado (registarResultado (Resultado 23 1 23 0 Terminou)(pilotosTeste ++ [Piloto 23 "Novo Piloto" "Portugal" 99])corridasTeste resultadosTeste)


------------------------------------------------------------------------------------------

7. Testes Limite - Aqui Estão alguns testes rápidos e explicados de alguns casos limite.

Teste 1 — Consultar um piloto inexistente:
   
    mostrarResultadosPiloto 999 corridasTeste resultadosTeste


Teste 2 — Pontos de um piloto sem resultados:
   
    mostrarPontosPiloto 1 pilotosTeste []


Teste 3 — Estatísticas de um piloto sem resultados:
   
    mostrarEstatisticasPiloto 1 pilotosTeste []


Teste 4 — Classificação sem resultados:
   
    mostrarClassificacaoPilotos pilotosTeste []


Teste 5 — Calendário vazio:
  
    mostrarCalendario []



------------------------------------------------------------------------------------------

8. Testes de Erro - Aqui estão alguns testes rápidos e explícitos de alguns casos de erro.

Teste 1 — Registar um piloto com ID duplicado:
   
    mostrarRegistoPiloto(registarPiloto (Piloto 1 "Novo Piloto" "Portugal" 99) pilotosTeste)


Teste 2 — Registar um piloto com nome duplicado:
   
    mostrarRegistoPiloto(registarPiloto (Piloto 23 "Lando Norris" "Portugal" 99) pilotosTeste)


Teste 3 — Registar uma equipa com apenas um piloto:
   
    mostrarRegistoEquipa(registarEquipa (Equipa 12 "Nova Equipa" "Portugal" [1]) pilotosTeste equipasTeste)


Teste 4 — Registar uma corrida num circuito já utilizado:
    
    mostrarRegistoCorrida(registarCorrida (Corrida 7 "Grande Premio Alternativo" "Albert Park" "Portugal" 7) corridasTeste)


Teste 5 — Registar um resultado numa posição já ocupada:
    
    mostrarRegistoResultado(registarResultado (Resultado 23 1 1 25 Terminou)(pilotosTeste ++ [Piloto 23 "Novo Piloto" "Portugal" 99])corridasTeste resultadosTeste)




