# 2. Projeto Lógico (Logical Design Document)

> Arquitetura de rede independente de marcas: topologia, endereçamento, regras de tráfego e pilha de software.

## 2.1 Topologia hierárquica em três camadas

| Camada | Equipamento | Função |
| :--- | :--- | :--- |
| **Core** | Firewall OPNsense | Saída para a rede da UFS/internet, roteamento entre VLANs, regras de acesso, DHCP, DNS local, VPN e publicação do questionário |
| **Distribuição** | Switch gerenciável 8 portas | Concentra o servidor e o switch de acesso; separa as VLANs por trunk 802.1Q |
| **Acesso** | Switch gerenciável 16 portas PoE + access point | Atende as 5 estações, a impressora e o Wi-Fi (equipe e participantes) |

```mermaid
flowchart TB
    UFS((Rede da UFS<br/>e Internet))
    PART_EXT[Participantes on-line<br/>HTTPS 443]
    COORD[Coordenação em casa<br/>VPN WireGuard]

    subgraph CORE[Core]
        FW[Firewall OPNsense<br/>gateway de todas as VLANs]
    end
    subgraph DIST[Distribuição]
        SWD[Switch gerenciável 8p]
    end
    subgraph SRV[VLAN 20 - Servidores]
        SERVER[Servidor NutriColeta<br/>10.20.20.10]
    end
    subgraph ACC[Acesso]
        SWA[Switch gerenciável 16p PoE]
        AP[Access Point Wi-Fi 6]
    end
    subgraph EQ[VLAN 30 - Equipe]
        PC[5 estações<br/>PT01 a PT05]
        IMP[Impressora]
    end
    subgraph PA[VLAN 40 - Participantes]
        CEL[Celulares e tablets<br/>dos participantes]
    end

    UFS --- FW
    PART_EXT -.-> FW
    COORD -.-> FW
    FW ===|trunk 802.1Q| SWD
    SWD --- SERVER
    SWD ===|trunk 802.1Q| SWA
    SWA --- PC
    SWA --- IMP
    SWA ---|PoE + trunk| AP
    AP -.- CEL
```

Os participantes, dentro ou fora do laboratório, só alcançam o servidor pela porta 443. Todo tráfego entre VLANs passa pelo firewall.

## 2.2 Endereçamento IP e VLANs

Faixa interna: `10.20.0.0/16` (IPv4) e `fd20:20::/48` (IPv6 ULA).

| VLAN | Nome | IPv4 | Gateway | IPv6 | Hosts úteis | Uso |
| :-: | :--- | :--- | :--- | :--- | :-: | :--- |
| 10 | GERENCIA | 10.20.10.0/28 | 10.20.10.1 | fd20:20:0:10::/64 | 14 | Firewall, switches, access point, estação de TI |
| 20 | SERVIDORES | 10.20.20.0/28 | 10.20.20.1 | fd20:20:0:20::/64 | 14 | Servidor NutriColeta (zona publicada) |
| 30 | EQUIPE | 10.20.30.0/27 | 10.20.30.1 | fd20:20:0:30::/64 | 30 | 5 estações, impressora, notebooks da equipe |
| 40 | PARTICIPANTES | 10.20.40.0/24 | 10.20.40.1 | fd20:20:0:40::/64 | 254 | Celulares dos participantes durante coletas |
| 99 | VPN | 10.20.99.0/28 | 10.20.99.1 | – | 14 | Acesso remoto da coordenação |

> A VLAN 40 é /24 porque uma coleta presencial pode reunir dezenas de celulares ao mesmo tempo. A VLAN 30 é /27: 30 endereços cobrem a equipe atual com folga para dobrar.

### Endereços fixos
| Equipamento | VLAN | IPv4 | Nome DNS |
| :--- | :-: | :--- | :--- |
| Firewall OPNsense | 10 | 10.20.10.1 | fw.lean.lan |
| Switch de distribuição | 10 | 10.20.10.2 | sw-dist.lean.lan |
| Switch de acesso | 10 | 10.20.10.3 | sw-acesso.lean.lan |
| Access point | 10 | 10.20.10.4 | ap.lean.lan |
| Estação de TI | 10 | 10.20.10.10 | ti.lean.lan |
| **Servidor NutriColeta** | 20 | **10.20.20.10** | **nutricoleta.lean.lan** |
| Estações PT01 a PT05 | 30 | 10.20.30.11 a .15 (reserva DHCP) | pt01 ... pt05.lean.lan |
| Impressora | 30 | 10.20.30.20 | impressora.lean.lan |
| Pool DHCP equipe | 30 | 10.20.30.21 a .30 | – |
| Pool DHCP participantes | 40 | 10.20.40.10 a .250 (concessão de 2 horas) | – |

### Portas dos switches
| Switch | Porta | Modo | VLAN |
| :--- | :--- | :--- | :--- |
| Distribuição | 1 (firewall) | Trunk | 10, 20, 30, 40 |
| Distribuição | 2 (servidor) | Acesso | 20 |
| Distribuição | 3 (estação TI) | Acesso | 10 |
| Distribuição | 8 (switch de acesso) | Trunk | 10, 30, 40 |
| Acesso | 1 a 5 (PT01 a PT05) | Acesso | 30 |
| Acesso | 6 (impressora) | Acesso | 30 |
| Acesso | 7 (access point, PoE) | Trunk | 10 nativa, 30, 40 |
| Acesso | 8 a 15 | Desativadas | – |
| Acesso | 16 (uplink) | Trunk | 10, 30, 40 |

### Redes Wi-Fi
| SSID | VLAN | Segurança |
| :--- | :-: | :--- |
| LEAN-EQUIPE | 30 | WPA3, senha conhecida só pela equipe |
| LEAN-PESQUISA | 40 | WPA2/WPA3 com senha divulgada na coleta, isolamento entre clientes |

## 2.3 Matriz de tráfego e regras de firewall

Política padrão: **negar tudo**. Regras aplicadas no OPNsense, em ordem.

| # | Origem | Destino | Protocolo | Porta | Ação | Motivo |
| :-: | :--- | :--- | :-: | :-: | :-: | :--- |
| 1 | VLAN 40 (Participantes) | 10.20.20.10 | TCP | 443 | Permitir | Responder questionários |
| 2 | VLAN 40 | Firewall | UDP | 53, 67-68 | Permitir | DNS e DHCP |
| 3 | VLAN 40 | 10.20.0.0/16 (demais redes internas) | Qualquer | Qualquer | **Negar** | Celulares não enxergam a equipe nem os equipamentos |
| 4 | VLAN 40 | Internet | TCP | 80, 443 | Permitir | Navegação básica dos participantes |
| 5 | VLAN 30 (Equipe) | 10.20.20.10 | TCP | 443 | Permitir | Criar e gerenciar questionários |
| 6 | VLAN 30 | Firewall | UDP/TCP | 53, 67-68 | Permitir | DNS e DHCP |
| 7 | VLAN 30 | Internet | TCP | 80, 443 | Permitir | Navegação da equipe |
| 8 | VLAN 30 | VLAN 10 | Qualquer | Qualquer | **Negar** | Equipe não altera equipamentos de rede |
| 9 | 10.20.10.10 (TI) | VLAN 10 e 10.20.20.10 | TCP | 22, 443 | Permitir | Administração |
| 10 | 10.20.20.10 (Servidor) | Servidor de e-mail da UFS | TCP | 587 | Permitir | Envio de convites e lembretes |
| 11 | 10.20.20.10 | Internet | TCP | 443 | Permitir | Atualizações |
| 12 | 10.20.20.10 | Firewall | UDP | 53, 123 | Permitir | DNS e NTP |
| 13 | VLAN 20 | VLANs 30 e 40 | Qualquer | Qualquer | **Negar** | Servidor não inicia conexões com usuários |
| 14 | Internet | Firewall (WAN) → 10.20.20.10 | TCP | 443 | Encaminhar (NAT) | Participantes on-line |
| 15 | Internet | Firewall (WAN) | UDP | 51820 | Permitir | VPN da coordenação |
| 16 | VLAN 99 (VPN) | 10.20.20.10 | TCP | 443 | Permitir | Coordenação acessa de casa |
| 17 | Qualquer | Qualquer | Qualquer | Qualquer | **Negar** | Regra padrão |

### Proteção da área administrativa
A regra 14 publica o servidor na internet para que participantes respondam de casa. Para que isso **não** exponha o painel da equipe, o Nginx do servidor bloqueia a página de login administrativo para qualquer origem fora de `10.20.30.0/27` (equipe), `10.20.10.10` (TI) e `10.20.99.0/28` (VPN). De fora, só as páginas de resposta funcionam.

## 2.4 Arquitetura do serviço de software livre

O NutriColeta é a versão comercializada do **LimeSurvey Community Edition** (licença GNU GPL v2 ou posterior), configurado e mantido pela nossa equipe.

| Camada | Software livre | Função |
| :--- | :--- | :--- |
| Sistema operacional | Ubuntu Server 24.04 LTS | Base do servidor |
| Contêineres | Docker Engine + Compose | Execução reproduzível e isolada |
| Proxy reverso | Nginx | HTTPS, restrição da área administrativa, marca NutriColeta |
| Aplicação | LimeSurvey 7 (PHP + Apache, imagem `martialblog/limesurvey`) | Criação de questionários, coleta e estatísticas |
| Banco de dados | MariaDB 11.4 | Questionários e respostas |
| Firewall | OPNsense | VLANs, regras, NAT, VPN WireGuard |
| Backup | `mariadb-dump` + `tar` + `cron` | Cópia diária do banco e dos arquivos enviados |

```
 Equipe (VLAN 30)  ─┐
 Participantes ─────┼──HTTPS 443──> [ Nginx ]  (login administrativo só da equipe/VPN)
 (VLAN 40 / internet)│                   │ HTTP 8080 (somente local)
                                         v
              +------------- Docker Compose -------------+
              |  [ nutricoleta_app ] ───> [ nutricoleta_db ] |
              |   LimeSurvey 7 (Apache)     MariaDB 11.4      |
              |   volume: uploads            volume: dados    |
              +-----------------------------------------------+
                  cron 02:00 -> backup.sh -> HD externo
```

| Ambiente | Onde | Finalidade |
| :--- | :--- | :--- |
| Produção | Servidor no rack do LEAN (VLAN 20) | Pesquisas reais |
| Demonstração | AWS EC2 (Learner Lab) | Test drive com dados fictícios |

Os arquivos de implantação estão em [`/iac`](../iac/).
