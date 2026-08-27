# Modulador PWM via Chaves Físicas (FPGA)

Implementação em nível RTL de um gerador de Modulação por Largura de Pulso (PWM) na FPGA Intel MAX 10, utilizando arquitetura de comparador lógico.

## Arquitetura do Hardware

* **Base de Tempo:** Contador síncrono *free-running* de 8 bits operando na frequência nativa de 50 MHz, gerando um período de chaveamento de aproximadamente 195 kHz.
* **Datapath e Controle:** Entrada estática paralela de 8 bits originada das chaves de hardware (`SW[7:0]`), atuando como registrador de limite para o *Duty Cycle* (0 a 255).
* **Multiplexação Espacial:** Sinal modulado resultante é distribuído simultaneamente para um arranjo de 10 LEDs, demonstrando variação linear de luminosidade sem cintilação detectável.

## Toolchain
* **Hardware:** Terasic DE10-Lite (Intel MAX 10 10M50DAF484C7G).
* **Síntese e Implementação:** Intel Quartus Prime Lite Edition.

## Autor
Denis Jeronimo Viana Filho
Desenvolvedor de Software e Hardware