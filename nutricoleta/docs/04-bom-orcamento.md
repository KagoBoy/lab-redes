# 4. BOM (Bill of Materials) com Orçamento Estimado

> Valores de referência do mercado brasileiro em 2026. Confirmar com **no mínimo 3 cotações** antes da compra.

Dimensionamento: 5 estações da equipe, 8 pontos de rede, Wi-Fi para até 40 participantes por coleta.

## 4.1 Rede e servidor

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| 01 | Servidor NutriColeta: mini PC Intel Core i5 (4 núcleos), 16 GB RAM, SSD NVMe 512 GB, porta Gigabit | 1 | R$ 3.500,00 | R$ 3.500,00 |
| 02 | Firewall: mini appliance com 4 portas Gigabit, 8 GB RAM, SSD 128 GB (OPNsense) | 1 | R$ 1.800,00 | R$ 1.800,00 |
| 03 | Switch de distribuição gerenciável 8 portas Gigabit, VLAN 802.1Q, 19" | 1 | R$ 1.200,00 | R$ 1.200,00 |
| 04 | Switch de acesso gerenciável 16 portas Gigabit PoE+, VLAN 802.1Q, 19" | 1 | R$ 2.200,00 | R$ 2.200,00 |
| 05 | Access point Wi-Fi 6 dual band, PoE, múltiplos SSIDs com VLAN, suporte a 40+ clientes | 1 | R$ 700,00 | R$ 700,00 |
| 06 | Rack de parede 19" 12U, 450 mm, porta de vidro e ventilação | 1 | R$ 850,00 | R$ 850,00 |
| 07 | Patch panel Cat6 12 portas 1U | 1 | R$ 250,00 | R$ 250,00 |
| 08 | Guia de cabos horizontal 1U | 2 | R$ 60,00 | R$ 120,00 |
| 09 | Bandeja fixa 1U | 2 | R$ 120,00 | R$ 240,00 |
| 10 | Régua de tomadas 19" 8 tomadas | 1 | R$ 150,00 | R$ 150,00 |
| 11 | Nobreak senoidal rack 2U 1200VA | 1 | R$ 2.600,00 | R$ 2.600,00 |
| 12 | Caixa de cabo Cat6 U/UTP 305 m | 1 | R$ 900,00 | R$ 900,00 |
| 13 | Tomada RJ45 Cat6 (keystone) com caixa de sobrepor | 8 | R$ 25,00 | R$ 200,00 |
| 14 | Patch cord Cat6 1,5 m (cores do plano de identificação) | 20 | R$ 20,00 | R$ 400,00 |
| 15 | Canaletas 50x20 mm, eletroduto, caixas de passagem e fixação | 1 | R$ 700,00 | R$ 700,00 |
| 16 | HD externo USB 2 TB (backup) | 1 | R$ 450,00 | R$ 450,00 |
| 17 | Etiquetas autolaminadas para cabos | 1 | R$ 80,00 | R$ 80,00 |
| | **Subtotal – rede e servidor** | | | **R$ 16.340,00** |

## 4.2 Área de trabalho (se o laboratório ainda não possuir)

| Item | Descrição Técnica | Qtd | Valor Unitário Estimado (R$) | Valor Total Estimado (R$) |
| :---: | :--- | :---: | :---: | :---: |
| 18 | Computador desktop Intel Core i5, 8 GB RAM, SSD 256 GB, monitor 23", teclado e mouse | 5 | R$ 3.800,00 | R$ 19.000,00 |
| 19 | Impressora multifuncional laser em rede (relatórios e QR Codes das coletas) | 1 | R$ 1.800,00 | R$ 1.800,00 |
| 20 | Projetor multimídia 3500 lumens (atividades educativas e apresentação de resultados) | 1 | R$ 3.200,00 | R$ 3.200,00 |
| | **Subtotal – área de trabalho** | | | **R$ 24.000,00** |

## 4.3 Serviços e licenças

| Item | Descrição | Qtd | Valor |
| :---: | :--- | :---: | :---: |
| 21 | Instalação do cabeamento, montagem do rack, configuração de firewall, VLANs, servidor e NutriColeta, certificação dos 8 pontos | Lote | Sob consulta |
| 22 | Treinamento da equipe (1 sessão + vídeo de apoio) | Lote | Incluso |
| 23 | Licenças (Ubuntu, Docker, Nginx, MariaDB, OPNsense, LimeSurvey) | – | **R$ 0,00** |

## 4.4 Resumo do investimento

| Cenário | Itens | Valor estimado |
| :--- | :--- | :---: |
| **Completo** | Rede, servidor e área de trabalho | **R$ 40.340,00** |
| **Laboratório já tem computadores** | Rede e servidor | **R$ 16.340,00** |
| **Laboratório já tem rede** | Servidor, nobreak e HD de backup (itens 01, 11 e 16) | **R$ 6.550,00** |

> **Sobre o dimensionamento:** a proposta inicial previa um switch de 48 portas e um rack de 24U. Para 5 estações e 8 pontos, isso deixaria mais de 80% das portas ociosas. O switch de 16 portas e o rack de 12U atendem com folga para dobrar a equipe, com custo bem menor.
