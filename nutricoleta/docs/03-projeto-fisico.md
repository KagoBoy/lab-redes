# 3. Projeto Físico (Physical Design Document)

## 3.1 Premissas
- Sala do LEAN com cerca de **6 m x 5 m**, com bancada para 5 estações e mesa de reunião usada nas coletas presenciais.
- Rack de parede de **12U** instalado acima da bancada da coordenação, a 1,80 m do piso.
- Cabeamento horizontal **Cat6 U/UTP** (ABNT NBR 14565 / ANSI/TIA-568).
- Encaminhamento por **canaleta de PVC 50x20 mm** junto ao rodapé e **eletroduto aparente** até o access point no teto.
- Ponto de entrada da rede da UFS chegando ao rack pela tubulação existente.

## 3.2 Planta baixa e lançamento de cabos

**8 pontos de rede:** PT01 a PT05 (estações), PT06 (impressora), PT07 (access point) e PT08 (reserva, ao lado do projetor).

```
                               6,00 m
   +-----------------------------------------------------------+
   |  PORTA                                                     |
   |  ___                                [RACK 12U]             |
   | |   |                              (parede leste, 1,80 m)  |
   |  ---                                   ||                  |
   |   ======== CANALETA NO RODAPÉ ==========++===============  |
   |   ||                                                   ||  |
   |   ||   PT01    PT02    PT03    PT04       PT05         ||  |
   |   ||   [PC]    [PC]    [PC]    [PC]       [PC]         ||  | 5,00 m
   |   ||   ===== BANCADA DA EQUIPE (parede norte) =====    ||  |
   |   ||                                                   ||  |
   |   ||                (AP) PT07 - teto                   ||  |
   |   ||                                                   ||  |
   |   ||     +------- MESA DE COLETA (participantes) ---+  ||  |
   |   ||     |                                          |  ||  |
   |   ||     +------------------------------------------+  ||  |
   |   PT06 [IMPRESSORA]                 PT08 (reserva/projetor)|
   +-----------------------------------------------------------+
   LEGENDA:  === canaleta 50x20 mm no rodapé   || descida/subida
             PTxx tomada RJ45 Cat6   (AP) access point no teto via eletroduto
```

| Ponto | Trajeto | Comprimento estimado |
| :--- | :--- | :-: |
| PT01 a PT05 | Rack → canaleta da parede norte | 6, 7, 8, 9 e 11 m (41 m) |
| PT06 | Rack → canaleta oeste/sul | 12 m |
| PT07 (AP) | Rack → eletroduto no teto até o centro da sala | 7 m |
| PT08 | Rack → canaleta sul | 9 m |
| **Subtotal** | | **69 m** |
| Folga técnica (~30%) | | 21 m |
| **Total** | | **≈ 90 m (compra: 1 caixa de 305 m, com sobra para expansão)** |

## 3.3 Ocupação do rack (12U)

```
======================================================================
                     TOPO DO RACK (VENTILAÇÃO)
======================================================================
[U12] [=================== RÉGUA DE TOMADAS 19" (8T) =====================]
[U11] [===== BANDEJA: FIREWALL OPNsense + PONTO DE ENTRADA DA REDE UFS ====]
[U10] [------------------ GUIA DE CABOS HORIZONTAL ------------------------]
[U09] [=============== SWITCH DE DISTRIBUIÇÃO GERENCIÁVEL 8P ===============]
[U08] [=================== PATCH PANEL CAT6 12P (PT01-PT08) ===============]
[U07] [------------------ GUIA DE CABOS HORIZONTAL ------------------------]
[U06] [=============== SWITCH DE ACESSO GERENCIÁVEL 16P PoE ================]
[U05] [====== BANDEJA: SERVIDOR NUTRICOLETA (MINI PC) + HD DE BACKUP ======]
[U04] [======================== RESERVA ===================================]
[U03] [======================== RESERVA ===================================]
[U02] [     NOBREAK SENOIDAL RACK 1200VA                                   ] (2U)
[U01] [____________________________________________________________________]
======================================================================
                            BASE DO RACK
======================================================================
```

**Ocupação:** 10U de 12U, com 2U de reserva para um segundo patch panel ou um servidor adicional.

## 3.4 Identificação dos cabos

Padrão ANSI/TIA-606: `LEAN-PP1-NN`, com a mesma etiqueta na tomada, no patch panel e nas duas pontas do cabo.

| Etiqueta | Ponto | Patch panel | Switch / porta | VLAN | Equipamento | Cor do patch cord |
| :--- | :-: | :-: | :-: | :-: | :--- | :-: |
| LEAN-PP1-01 | PT01 | 01 | Acesso / 1 | 30 | Estação 1 (coordenação) | Azul |
| LEAN-PP1-02 | PT02 | 02 | Acesso / 2 | 30 | Estação 2 | Azul |
| LEAN-PP1-03 | PT03 | 03 | Acesso / 3 | 30 | Estação 3 | Azul |
| LEAN-PP1-04 | PT04 | 04 | Acesso / 4 | 30 | Estação 4 | Azul |
| LEAN-PP1-05 | PT05 | 05 | Acesso / 5 | 30 | Estação 5 | Azul |
| LEAN-PP1-06 | PT06 | 06 | Acesso / 6 | 30 | Impressora | Amarelo |
| LEAN-PP1-07 | PT07 | 07 | Acesso / 7 | Trunk | Access point | Amarelo |
| LEAN-PP1-08 | PT08 | 08 | Desconectado | – | Reserva | – |
| LEAN-UPL-01 | – | – | Firewall ↔ Distribuição / 1 | Trunk | Uplink | Verde |
| LEAN-UPL-02 | – | – | Distribuição / 8 ↔ Acesso / 16 | Trunk | Uplink | Verde |
| LEAN-SRV-01 | – | – | Distribuição / 2 | 20 | Servidor NutriColeta | Vermelho |
| LEAN-GER-01 | – | – | Distribuição / 3 | 10 | Estação de TI | Cinza |

## 3.5 Plano de certificação

Cada enlace permanente é testado com certificador de cabos (perfil "TIA Cat 6 Permanent Link"). O relatório é anexado a esta documentação após a instalação.

| Parâmetro | O que mede | Critério de aprovação |
| :--- | :--- | :--- |
| Mapa de fios | Pares invertidos, abertos ou em curto | 8 vias corretas no padrão T568B |
| Comprimento | Tamanho do enlace | ≤ 90 m |
| Perda de inserção | Atenuação do sinal | Abaixo do limite Cat6 de 1 a 250 MHz |
| NEXT / PS NEXT | Paradiafonia (interferência na mesma ponta) | Acima do limite Cat6 |
| ACR-F (FEXT) | Telediafonia (interferência na ponta oposta) | Acima do limite Cat6 |
| Perda de retorno | Reflexões em conectores e emendas | Acima do limite Cat6 |
| Atraso / delay skew | Tempo de propagação e diferença entre pares | ≤ 498 ns / ≤ 44 ns |

| Etiqueta | Comprimento (m) | Mapa | Inserção (dB) | NEXT (dB) | ACR-F (dB) | Retorno (dB) | Resultado |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| LEAN-PP1-01 | | | | | | | |
| LEAN-PP1-02 | | | | | | | |
| LEAN-PP1-03 | | | | | | | |
| LEAN-PP1-04 | | | | | | | |
| LEAN-PP1-05 | | | | | | | |
| LEAN-PP1-06 | | | | | | | |
| LEAN-PP1-07 | | | | | | | |
| LEAN-PP1-08 | | | | | | | |

*Valores de margem a preencher no dia da certificação.*
