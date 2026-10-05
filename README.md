# Projeto Prático para Concepção de Veículos Inteligentes

## Exercício 1 - Localização de veículo com Filtro de Kalman Estendido (EKF)

Projeto desenvolvido para a disciplina de Concepção de Veículos Inteligentes.

- **Professor:** Prof. PhD Daniel Alves de Lima
- **Instituição:** DAT, Universidade Federal de Lavras (UFLA)
- **Nível:** Pós-graduação
- **Ambiente:** MATLAB

## Objetivo

Estudar a localização de um veículo inteligente por meio da fusão de sensores e implementar um Filtro de Kalman Estendido (EKF). O trabalho prático da disciplina sugere simular ao menos dois sensores com seus erros associados e estimar a pose do veículo com uma técnica de localização, como EKF ou filtro de partículas.

## Etapa inicial: modelo dinâmico

Como preparação, será estudado o exercício prático apresentado ao final do material **Aula 3 - Conceitos Gerais**. A proposta é completar a função `DynamicModel` da classe `Robot`, implementar as equações indicadas no slide 86 e comparar a simulação com diferentes valores de `delta_t`.

`delta_t` (ou `Δt`) é o intervalo de tempo usado pelo simulador para integrar o movimento do robô e atualizar sua pose. Um valor menor atualiza o movimento em passos mais curtos e pode representar a trajetória com mais precisão, mas exige mais cálculos. Um valor maior reduz o número de atualizações, mas pode aumentar o erro numérico. Os valores pedidos no exercício correspondem a:

- `delta_t = 0.001 s` (1 ms)
- `delta_t = 0.01 s` (10 ms)
- `delta_t = 0.1 s` (100 ms)

Os resultados e as diferenças observadas para cada passo serão registrados aqui. A classe `Robot` e o simulador ainda precisam ser localizados ou adicionados ao projeto.

## Dados e arquivos existentes

A pasta contém arquivos MATLAB de conversão de coordenadas e dados de GPS/CAN que poderão apoiar as etapas de localização e fusão sensorial:

- `gps_gga_data.txt`: dados GPS no formato GGA.
- `can_speed_data.txt`: dados de velocidade CAN.
- `can_steer_data.txt`: dados de direção/esterçamento CAN.
- `real_data.mat`: conjunto de dados MATLAB.
- Arquivos `.m`: funções auxiliares para conversão de coordenadas e processamento dos dados.

O formato, as unidades, a origem e a adequação desses dados ao EKF ainda devem ser conferidos antes de usá-los nos resultados.

## Plano de trabalho

1. Entender e implementar o modelo dinâmico do veículo usado no simulador.
2. Executar e comparar a simulação para os três valores de `delta_t` propostos na Aula 3.
3. Inspecionar os dados GPS e CAN, identificando unidades, frequências e erros dos sensores.
4. Definir o vetor de estado, o modelo de movimento, o modelo de observação e as matrizes de ruído do EKF.
5. Implementar a fusão sensorial e comparar a estimativa com as leituras individuais e, quando possível, com uma referência.
6. Documentar metodologia, resultados, limitações e instruções de reprodução.

## Como executar

Instruções de execução serão adicionadas quando o código principal e suas dependências forem identificados. Por enquanto, abra esta pasta como pasta atual no MATLAB e execute os scripts somente depois de confirmar seus requisitos e arquivos de entrada.

## Entregas previstas

Conforme o enunciado do trabalho prático, a entrega de pós-graduação inclui:

- Artigo escrito com pelo menos quatro páginas, em duas colunas, explicando o sistema e apresentando resultados.
- Vídeo do funcionamento do sistema.
- Apresentação de dez minutos sobre a estratégia e os problemas encontrados.
- Código-fonte completo da implementação.

## Referências de partida

- **Exercício Prático - Concepção de Veículos Inteligentes.** Enunciado do trabalho da disciplina.
- **Aula 3 - Conceitos Gerais.** Material de aula; exercício final sobre o modelo dinâmico da classe `Robot`.
- von Hundelshausen, F.; Himmelsbach, M.; Hecker, F.; Mueller, A.; Wuensche, H.-J. (2008). *Driving with tentacles: Integral structures for sensing and motion*. Journal of Field Robotics, 25(9), 640-673.

## Histórico

Este README descreve o escopo planejado. A implementação e os resultados serão atualizados conforme o projeto avançar.
