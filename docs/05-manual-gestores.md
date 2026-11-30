# 📘 Manual Executivo: NutriColeta – Questionários para Pesquisa em Nutrição

> **Empresa Fornecedora:** Yan Victor  
> **Categoria do Serviço:** Coleta de Dados de Pesquisa e Questionários On-line  
> **Modelo de Implantação:** Instalação Local (na infraestrutura do cliente) realizada pela nossa equipe

---

## 1. O que é e para que serve?

O **NutriColeta** é uma plataforma de questionários instalada na rede do seu laboratório para ajudar equipes de pesquisa a **criar pesquisas, coletar respostas pelo celular e transformar os resultados em relatórios**, com os dados dos participantes guardados dentro da própria instituição.

**Principais benefícios para o laboratório:**
* **Fim da digitação de questionários em papel:** o participante responde pelo celular e a resposta já entra organizada, sem erro de transcrição.
* **Dados sensíveis sob controle da instituição:** as respostas ficam num equipamento do próprio laboratório, o que facilita atender à LGPD e às exigências do Comitê de Ética.
* **Coleta presencial e a distância:** o mesmo questionário pode ser respondido no laboratório, pelo Wi-Fi das coletas, ou de casa, por um link ou QR Code.
* **Relatórios prontos:** gráficos por pergunta e exportação para planilha e para programas estatísticos.

---

## 2. Como funciona a contratação e implantação local

O **NutriColeta** não cobra mensalidade nem limita o número de respostas, porque roda **dentro do seu laboratório**:

1. **Aquisição dos Equipamentos:** o laboratório providencia o servidor e os itens listados na tabela abaixo.
2. **Instalação Chave na Mão:** a equipe técnica da **Yan Victor** instala o cabeamento, configura a rede separando equipe e participantes, instala o sistema, cria as contas da equipe e faz o treinamento.
3. **Acesso Simplificado:** a equipe acessa pelo navegador de qualquer computador do laboratório; os participantes, pelo link ou QR Code de cada questionário.

---

## 3. Lista de Compras: Equipamentos Necessários (Infraestrutura Local)

| Equipamento | Especificação Mínima (Para Cotação) | Obrigatório? | Para que serve na solução? |
| :--- | :--- | :---: | :--- |
| **Servidor Local / Mini PC Dedicado** | Processador de 4 núcleos (Core i5 ou equivalente), 16 GB de RAM, SSD de 512 GB, porta de rede Gigabit | Sim | **Equipamento principal**, onde o sistema roda e onde ficam guardadas todas as respostas. |
| **Firewall / Roteador** | Mini appliance com 4 portas de rede Gigabit | Sim | Protege a rede, separa equipe e participantes e permite responder de fora do laboratório com segurança. |
| **Switch de Rede** | Switch gerenciável Gigabit de 16 portas com alimentação PoE | Sim | Liga as estações, a impressora e a antena Wi-Fi. |
| **Switch de Distribuição** | Switch gerenciável Gigabit de 8 portas | Recomendado | Mantém o servidor separado dos computadores da equipe. |
| **Access Point Wi-Fi** | Wi-Fi 6, alimentado pelo cabo de rede, com redes separadas | Sim | Rede para os celulares dos participantes durante as coletas, isolada da rede da equipe. |
| **Rack de Parede** | Rack 12U com porta e ventilação | Sim | Organiza e protege os equipamentos. |
| **Cabeamento Estruturado** | Cabos Cat6, patch panel de 12 portas, tomadas de rede e canaletas | Sim | Leva a rede até as 5 mesas de trabalho. |
| **Nobreak** | Nobreak senoidal de 1200VA | Sim | Mantém o servidor ligado em quedas de energia durante uma coleta. |
| **HD Externo para Backup** | HD externo de 2 TB | Sim | Cópia diária das respostas. |
| **Computadores da Equipe** | Desktop com 8 GB de RAM e navegador atualizado | Sim | Criação dos questionários e acompanhamento dos resultados. |
| **Projetor Multimídia** | 3500 lumens | Opcional | Exibir o QR Code nas coletas presenciais e apresentar resultados. |

> **Resumo para o Setor de Compras:** se o laboratório já tem rede e computadores funcionando, basta comprar 1 mini PC dedicado, 1 nobreak e 1 HD externo (cerca de R$ 6,5 mil). Orçamento completo no [BOM](04-bom-orcamento.md).

---

## 4. Acesso à Versão de Demonstração na Nuvem (Test Drive)

Antes de comprar os equipamentos, teste o sistema no nosso ambiente de demonstração:

* **Link de Acesso (Nuvem):** `http://54.226.9.214/index.php/admin`
* **Usuário:** `admin`
* **Senha:** `Nutri2026`

### Roteiro de Avaliação Rápida (3 minutos):
1. **Painel Principal:** ao entrar (escolha o idioma **Português do Brasil** na tela de login), você vê todos os questionários do laboratório, com a situação de cada um.
2. **Simulação Prática:** abra o questionário **Hábitos alimentares de estudantes**, clique no ícone de **visualizar** (o olho, no topo) e responda como se fosse um participante.
3. **Relatórios Gerenciais:** em **Resultados**, veja as respostas recebidas e as estatísticas por pergunta, prontas para exportar.

*(Nota: este ambiente usa dados fictícios apenas para demonstração e pode ser reiniciado pela nossa equipe.)*

---

## 5. Manual de Primeiros Passos

1. **Entrar:** em qualquer computador do laboratório, abra o navegador e acesse **`https://nutricoleta.lean.lan/index.php/admin`**. Use o usuário e a senha entregues na instalação.
2. **Criar um questionário:** clique no **+** roxo, no topo. Clique no título "Questionário sem título" para renomeá-lo.
3. **Escrever as perguntas:** clique em "Sua pergunta aqui" e digite. Para cada pergunta, escolha o tipo: múltipla escolha, escala, texto livre, número.
4. **Testar:** clique no **olho** (visualizar) e responda como participante.
5. **Publicar:** clique em **Ativar**. A partir daí, o questionário recebe respostas.
6. **Distribuir:** em **Compartilhar**, copie o link ou baixe o QR Code para projetar ou imprimir.
7. **Acompanhar e exportar:** em **Resultados**, veja as estatísticas e exporte as respostas.

**Coleta presencial:** os participantes conectam o celular na rede Wi-Fi **LEAN-PESQUISA** (senha divulgada no dia) e leem o QR Code.

---

## 6. Vídeo de Treinamento

| Vídeo | Duração | Link |
| :--- | :-: | :--- |
| NutriColeta do início ao fim: criar, publicar, responder e ver os resultados | cerca de 3 min | [Assistir](https://drive.google.com/file/d/11Yf-mxescuql2-qNyFw0aL84gbylOy0i/view?usp=sharing) |

---

## 7. Suporte e Implantação

* **Empresa Responsável:** Yan Victor
* **Consultor Técnico:** Yan Victor
* **Prazo de Instalação Local:** 2 a 4 dias úteis após a entrega dos equipamentos (cabeamento, certificação dos pontos, configuração e treinamento)
