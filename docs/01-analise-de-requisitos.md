# 1. Análise de Requisitos

> Metodologia: Top-Down Network Design (Oppenheimer). Antes de escolher equipamentos, entender o cliente, o que ele faz e o que trafega na rede.

## 1.1 Escopo e objetivos

### Cliente
**Laboratório de Educação Alimentar e Nutricional (LEAN)**, da UFS. O laboratório desenvolve pesquisas sobre hábitos alimentares e ações de Educação Alimentar e Nutricional (EAN) com estudantes, escolas e comunidade. A equipe tem **5 pessoas com estação fixa** (coordenação, pesquisadores e bolsistas). Os participantes das pesquisas respondem pelos **próprios celulares, tablets ou notebooks**, dentro do laboratório ou de casa.

### Problema
Hoje os questionários são aplicados em papel ou em formulários on-line de serviços gratuitos de terceiros. Isso traz três problemas:
1. **Dados de participantes de pesquisa** (inclusive dados de saúde e de menores de idade) ficam guardados em servidores de empresas externas, o que complica o atendimento à LGPD e às exigências do Comitê de Ética.
2. As respostas em papel precisam ser **digitadas à mão**, com risco de erro.
3. Cada pesquisa gera planilhas em formatos diferentes, o que dificulta os **relatórios** e a comparação entre turmas e anos.

### Objetivo geral
Implantar no LEAN o serviço **NutriColeta**, uma plataforma de questionários on-line baseada em software livre, hospedada em servidor local do laboratório, com a rede necessária para a equipe criar os questionários e para os participantes responderem com segurança.

### Objetivos específicos
| # | Objetivo | Critério de aceite |
| :-: | :--- | :--- |
| R1 | Criar questionários com vários tipos de pergunta (escolha, escala, texto, numérica) | Um questionário de hábitos alimentares com 5 tipos de pergunta é criado em menos de 15 minutos |
| R2 | Distribuir o questionário por link e QR Code | Um participante abre o link no celular e responde sem instalar nada |
| R3 | Guardar as respostas dentro do laboratório | Banco de dados apenas no servidor local, com backup diário |
| R4 | Gerar estatísticas e exportar os dados | Gráficos por pergunta e exportação para planilha (CSV/Excel) e SPSS |
| R5 | Separar a rede da equipe da rede dos participantes | Celulares dos participantes não alcançam as estações da equipe (VLANs + firewall) |
| R6 | Permitir respostas de fora do laboratório | Questionário publicado em endereço público com HTTPS; área administrativa acessível só por dentro ou por VPN |
| R7 | Disponibilizar uma demonstração | Instância de teste funcionando na AWS (Learner Lab) |

### Fora do escopo
- Análise estatística avançada (feita pelos pesquisadores em softwares próprios, a partir da exportação).
- Integração com sistemas acadêmicos da UFS.
- Aplicativo móvel próprio (o questionário funciona no navegador do celular).

## 1.2 Estudo de viabilidade

### Viabilidade técnica
- O software escolhido é maduro, livre e amplamente usado em pesquisas acadêmicas.
- Roda em contêineres Docker com MariaDB, em um mini PC.
- A rede é pequena: 5 estações, 1 impressora, 1 access point.
- **Ponto de atenção:** para receber respostas de fora do laboratório, é preciso um endereço público e a liberação da porta 443 no firewall da UFS. Isso deve ser solicitado ao setor de TI da universidade.
- **Conclusão: viável.**

### Viabilidade econômica
- **Licenças: R$ 0,00** (software livre).
- Rede e servidor: cerca de **R$ 16,3 mil** (ver [BOM](04-bom-orcamento.md)).
- Se o laboratório já tiver rede, o investimento mínimo é servidor + nobreak + HD de backup (cerca de R$ 6,5 mil).
- Elimina custos de assinaturas de plataformas comerciais de formulários.
- **Conclusão: viável.**

### Viabilidade operacional
- A equipe usa a plataforma pelo navegador; os participantes, pelo celular.
- Interface em português.
- Treinamento rápido apoiado por vídeo (ver [Manual](05-manual-gestores.md)).
- **Conclusão: viável.**

### Riscos
| Risco | Probabilidade | Impacto | Mitigação |
| :--- | :-: | :-: | :--- |
| Vazamento de dados de participantes | Baixa | Alto | Servidor local, HTTPS, área administrativa restrita, VLANs e firewall |
| Perda de respostas por falha de disco | Baixa | Alto | Backup diário do banco e dos arquivos enviados, com cópia semanal fora do laboratório |
| Queda de energia durante uma coleta | Média | Médio | Nobreak; respostas parciais ficam salvas a cada página |
| Muitos participantes respondendo ao mesmo tempo no laboratório | Média | Baixo | Access point dedicado e VLAN própria para participantes |

## 1.3 Necessidades de comunicação de dados

### Usuários
| Perfil | Quantidade | Uso | Acesso |
| :--- | :-: | :--- | :--- |
| Coordenação | 1 | Aprova questionários, acompanha resultados | Estação fixa, VPN |
| Pesquisadores e bolsistas | 4 | Criam questionários, acompanham respostas, exportam dados | Estações fixas |
| Participantes | Até 40 por coleta presencial; ilimitado on-line | Respondem questionários | Celular no Wi-Fi do laboratório ou internet |
| Equipe de TI (nossa empresa) | 1 | Manutenção e backup | VLAN de gerência / VPN |

### Aplicações na rede
| Aplicação | Protocolo / porta | Volume | Criticidade |
| :--- | :--- | :--- | :-: |
| NutriColeta – área da equipe | HTTPS / TCP 443 | Baixo | Alta |
| NutriColeta – respostas dos participantes | HTTPS / TCP 443 | Picos durante coletas presenciais (até 40 celulares) | Alta |
| Envio de convites por e-mail | SMTP / TCP 587 (servidor de e-mail institucional) | Baixo | Média |
| Navegação e e-mail da equipe | HTTP/HTTPS 80/443 | Médio | Média |
| DNS / DHCP | UDP 53 / UDP 67-68 | Muito baixo | Alta |
| Impressão de relatórios e QR Codes | IPP 631 | Baixo | Baixa |
| Gerência dos equipamentos | SSH 22 / HTTPS 443 | Muito baixo | Alta |
| Acesso remoto da coordenação | WireGuard / UDP 51820 | Baixo | Média |

### Desempenho e disponibilidade
- **Rede interna:** 1 Gbps por estação (Cat6).
- **Wi-Fi:** Wi-Fi 6, dimensionado para 40 celulares simultâneos durante coletas.
- **Internet:** link institucional da UFS; uma pesquisa típica gera menos de 1 MB por resposta.
- **Disponibilidade:** 99% em horário de expediente; durante coletas agendadas, a equipe confirma o funcionamento antes de começar.
- **Crescimento:** até 10 estações sem troca de equipamentos.

### Requisitos de segurança (Stallings)
- **Confidencialidade:** dados de participantes acessíveis só para a equipe autenticada; HTTPS em todo o tráfego; área administrativa bloqueada para a internet.
- **Integridade:** backup diário com teste de restauração mensal; registros de quem alterou cada questionário.
- **Disponibilidade:** nobreak, contêineres com reinício automático e monitoramento.
- **Privacidade (LGPD):** os dados ficam na instituição, atendendo ao que é exigido pelo Comitê de Ética em Pesquisa.
