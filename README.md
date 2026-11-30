# NutriColeta – Questionários para Pesquisa em Nutrição

**Projeto de Redes – Laboratório de Redes de Computadores (DCOMP/UFS) – 2026.2**  
**Autor:** Yan Victor  
**Cliente:** Laboratório de Educação Alimentar e Nutricional (LEAN)

## Descrição executiva

O **NutriColeta** é uma plataforma de questionários on-line para o LEAN criar pesquisas sobre hábitos alimentares, coletar respostas pelo celular dos participantes (no laboratório ou a distância) e gerar relatórios, mantendo os dados dos participantes dentro da instituição.

O serviço usa o software livre **LimeSurvey Community Edition**, instalado em servidor local no rack do laboratório, com demonstração na nuvem AWS.

| Item | Resumo |
| :--- | :--- |
| Software livre | LimeSurvey 7 + MariaDB + Nginx + Docker, sobre Ubuntu Server 24.04 |
| Firewall | OPNsense: VLANs, NAT da porta 443, DHCP, DNS, VPN WireGuard |
| VLANs | 10 Gerência, 20 Servidores, 30 Equipe, 40 Participantes, 99 VPN |
| Estações / pontos | 5 estações, 8 pontos Cat6, rack 12U |
| Investimento | R$ 16.340,00 (rede + servidor); licenças R$ 0,00 |
| Demonstração | `http://54.226.9.214/index.php/admin` |

## Topologia

```
                 [ REDE UFS / INTERNET ]
                           |
  =========================|=========================  CORE
                 [ FIREWALL OPNsense ]
                           | trunk 802.1Q
  =========================|=========================  DISTRIBUIÇÃO
                [ SWITCH GERENCIÁVEL 8P ]
                   |                 |
            VLAN 20|                 | trunk
       [ SERVIDOR NUTRICOLETA ]      |
  ===================================|===============  ACESSO
                     [ SWITCH 16P PoE ] ---- [ ACCESS POINT ]
                        |        |             VLAN 30 / VLAN 40
                   [5 ESTAÇÕES] [IMPRESSORA]  (equipe / participantes)
```

## Implantação rápida

```bash
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git nutricoleta
cd nutricoleta/iac
cp .env.example .env      # preencher senhas
sudo docker compose up -d
```

Passo a passo completo (AWS e laboratório): [`iac/README.md`](iac/README.md).

## Estrutura

```
.
├── README.md
├── docs/
│   ├── 01-analise-de-requisitos.md
│   ├── 02-projeto-logico.md
│   ├── 03-projeto-fisico.md
│   ├── 04-bom-orcamento.md
│   └── 05-manual-gestores.md        (manual executivo / wiki)
├── iac/
│   ├── docker-compose.yml
│   ├── .env.example
│   ├── backup.sh
│   ├── nginx/ (demo, laboratório, ícone)
│   └── README.md
├── landing-page/index.html
└── .github/workflows/pages.yml      (publicação automática da landing page)
```

## Entregáveis

| # | Entregável | Documento |
| :-: | :--- | :--- |
| 1 | Análise de Requisitos | [docs/01-analise-de-requisitos.md](docs/01-analise-de-requisitos.md) |
| 2 | Projeto Lógico | [docs/02-projeto-logico.md](docs/02-projeto-logico.md) |
| 3 | Projeto Físico | [docs/03-projeto-fisico.md](docs/03-projeto-fisico.md) |
| 4 | BOM com Orçamento | [docs/04-bom-orcamento.md](docs/04-bom-orcamento.md) |
| 5 | Manual e Treinamento | [docs/05-manual-gestores.md](docs/05-manual-gestores.md) e wiki |
| 6 | Repositório | [/iac](iac/) e [/landing-page](landing-page/) |

## Landing page

Publicada pelo GitHub Pages via [`.github/workflows/pages.yml`](.github/workflows/pages.yml). Ativar em *Settings → Pages → Source: GitHub Actions*.

## Licença e créditos

NutriColeta é o nome comercial do serviço de implantação e suporte. O software é o **LimeSurvey Community Edition** (https://github.com/LimeSurvey/LimeSurvey), distribuído sob a **GNU GPL v2 ou posterior**. O código não foi modificado; a identidade visual da demonstração é aplicada pelo Nginx.
