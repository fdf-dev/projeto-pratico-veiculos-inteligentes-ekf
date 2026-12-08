# Modelo Dinâmico de Veículo: Simulação e Efeito do Passo de Integração

Implementação, em MATLAB, do modelo dinâmico não linear de bicicleta para um veículo, seguida de uma comparação entre diferentes passos de integração.

## Objetivo

Completar `Robot.DynamicModel` com as equações de forças laterais dos pneus, aceleração longitudinal e aceleração de guinada. A simulação compara `dt = 0,001 s`, `0,01 s` e `0,1 s` sob a mesma entrada de esterçamento.

## Como executar

Abra esta pasta no MATLAB e execute:

```matlab
teste_dinamico
```

O script cria e salva `resultados.png`. Requer MATLAB; os arquivos do exercício não dependem de toolboxes externos.

## Arquivos

- `Robot.m`: classe do robô e método `DynamicModel`.
- `teste_dinamico.m`: executa as três simulações.
- `resultados.png`: comparação das trajetórias, velocidade, ângulo de deriva e taxa de guinada.
- `Relatorio_Modelo_Dinamico.docx`: metodologia, resultados e discussão.

## Resultado resumido

Os passos de `0,001 s` e `0,01 s` produzem resultados muito próximos. Com `0,1 s`, aparecem oscilações transitórias maiores nos estados internos. O relatório recomenda `dt <= 0,01 s` para representar adequadamente a dinâmica neste experimento.

## Referência

von Hundelshausen, F.; Himmelsbach, M.; Hecker, F.; Mueller, A.; Wuensche, H.-J. (2008). “Driving with tentacles: Integral structures for sensing and motion”. *Journal of Field Robotics*, 25(9), 640–673.

Não foi definida uma licença de redistribuição para este repositório.
