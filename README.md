# Vendas Livraria

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=flat&logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)
![pandas](https://img.shields.io/badge/pandas-150458?style=flat&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=flat&logo=jupyter&logoColor=white)

**Análise de dados de uma livraria fictícia com PostgreSQL e Python.**

Banco de dados relacional modelado em PostgreSQL, com scripts de criação e carga de dados, consultas SQL que respondem a perguntas reais de negócio e um notebook em Python (pandas e matplotlib) que transforma essas consultas em gráficos.

O projeto cobre o ciclo completo de uma análise de dados: **modelar**, **popular**, **consultar** e **visualizar**.

---

## Sumário

- [Objetivos](#objetivos)
- [Tecnologias](#tecnologias)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Modelo de dados](#modelo-de-dados)
- [Como executar](#como-executar)
- [Consultas SQL](#consultas-sql)
- [Resultados](#resultados)
- [Conceitos praticados](#conceitos-praticados)
- [Melhorias futuras](#melhorias-futuras)
- [Autora](#autora)

---

## Objetivos

- Modelar um banco de vendas com integridade referencial e restrições de dados.
- Responder perguntas de negócio com SQL, do básico ao avançado.
- Documentar cada consulta com a pergunta que ela responde e suas limitações.
- Visualizar os resultados com gráficos reproduzíveis a partir do próprio banco.

## Tecnologias

| Tecnologia | Uso no projeto |
|---|---|
| PostgreSQL | Banco de dados relacional |
| SQL | Criação de tabelas, carga de dados e consultas analíticas |
| Python | Análise e visualização dos dados |
| pandas e matplotlib | Manipulação dos dados e geração dos gráficos |
| SQLAlchemy e psycopg2 | Conexão entre o Python e o PostgreSQL |
| python-dotenv | Leitura das credenciais a partir do arquivo `.env` |
| Jupyter Notebook | Análise e gráficos em um único documento |

## Estrutura do projeto

```
vendas-livraria/
├── scripts-banco/
│   ├── criar_tabelas.sql
│   ├── inserir_dados.sql
│   └── dados_adicionais.sql
├── consultas-analises/
│   ├── faturamento_mensal.sql
│   ├── livros_mais_vendidos.sql
│   └── comportamento_clientes.sql
├── visualizacoes/
│   ├── analise_vendas.ipynb
│   └── graficos/
│       ├── faturamento_mensal.png
│       ├── top_livros_faturamento.png
│       ├── top_autores_quantidade.png
│       ├── top_clientes_valor.png
│       ├── segmentacao_clientes.png
│       └── clientes_recorrentes.png
├── requirements.txt
├── .env.example
├── .gitignore
└── README.md
```

| Pasta | Conteúdo |
|---|---|
| `scripts-banco/` | Criação das tabelas e inserção dos dados |
| `consultas-analises/` | Consultas de negócio, uma por pergunta, comentadas |
| `visualizacoes/` | Notebook que executa as consultas e gera os gráficos |

## Modelo de dados

### Relacionamentos

```
clientes ──1:N──► venda ──1:N──► itens_venda ◄──N:1── livros

```

- Um **cliente** faz várias **vendas**.
- Uma **venda** tem vários **itens**.
- Um **livro** aparece em vários **itens** de venda.

### Tabela `clientes`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | INTEGER | Chave primária, gerada automaticamente |
| `nome` | VARCHAR(150) | Obrigatório |
| `email` | VARCHAR(150) | Obrigatório, único |
| `telefone` | VARCHAR(20) | Opcional |
| `cidade` | VARCHAR(100) | Opcional |
| `estado` | CHAR(2) | Opcional |
| `data_cadastro` | TIMESTAMPTZ | Padrão: data e hora atuais |

### Tabela `livros`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | INTEGER | Chave primária, gerada automaticamente |
| `isbn` | VARCHAR(20) | Obrigatório, único |
| `titulo` | VARCHAR(200) | Obrigatório |
| `autor` | VARCHAR(150) | Obrigatório |
| `preco` | NUMERIC(10,2) | Obrigatório, não negativo |

### Tabela `venda`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | INTEGER | Chave primária, gerada automaticamente |
| `data_compra` | TIMESTAMPTZ | Obrigatório, padrão: data e hora atuais |
| `modo_pagamento` | VARCHAR(20) | Obrigatório: crédito, débito, pix, boleto ou dinheiro |
| `cliente_id` | INTEGER | Chave estrangeira para `clientes(id)` |

### Tabela `itens_venda`

| Coluna | Tipo | Restrições |
|---|---|---|
| `id` | INTEGER | Chave primária, gerada automaticamente |
| `venda_id` | INTEGER | Obrigatório, chave estrangeira para `venda(id)` com `ON DELETE CASCADE` |
| `livro_id` | INTEGER | Obrigatório, chave estrangeira para `livros(id)` com `ON DELETE RESTRICT` |
| `quantidade` | INTEGER | Obrigatório, maior que zero |
| `preco_unitario` | NUMERIC(10,2) | Obrigatório, não negativo |

### Decisões de modelagem

- **Ids gerados pelo banco** (`GENERATED ALWAYS AS IDENTITY`): evita conflitos e valores informados manualmente.
- **Valores monetários em `NUMERIC(10,2)`:** evita os erros de arredondamento do ponto flutuante.
- **`preco_unitario` gravado no item da venda:** preserva o preço da época da compra, então o faturamento histórico continua correto se o preço do livro mudar.
- **Restrições `CHECK`:** garantem preço não negativo, quantidade positiva e formas de pagamento válidas.
- **`UNIQUE` em `email` e `isbn`:** impede cadastros duplicados.
- **Chaves estrangeiras:** apagar uma venda remove seus itens (`CASCADE`), mas um livro com vendas não pode ser apagado (`RESTRICT`).
- **Índices em `itens_venda(venda_id)` e `itens_venda(livro_id)`:** aceleram os `JOIN`s.

## Como executar

**Pré-requisitos:** PostgreSQL, o cliente `psql` e Python 3.

### 1. Banco de dados

```bash
# criar o banco
createdb -U seu_usuario livraria_db

# criar as tabelas e inserir os dados (nesta ordem)
psql -U seu_usuario -d livraria_db -f scripts-banco/criar_tabelas.sql
psql -U seu_usuario -d livraria_db -f scripts-banco/inserir_dados.sql
```

Os scripts também funcionam em qualquer cliente SQL (VS Code, DBeaver, pgAdmin), desde que respeitada a ordem acima.

### 2. Consultas de análise

```bash
psql -U seu_usuario -d livraria_db -f consultas-analises/faturamento_mensal.sql
psql -U seu_usuario -d livraria_db -f consultas-analises/livros_mais_vendidos.sql
psql -U seu_usuario -d livraria_db -f consultas-analises/comportamento_clientes.sql
```

### 3. Gráficos em Python

```bash
# criar e ativar o ambiente virtual
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\Activate.ps1

# instalar as dependências
pip install -r requirements.txt

# configurar as credenciais
cp .env.example .env            # depois edite o .env com usuário e senha do seu banco
```

Abra `visualizacoes/analise_vendas.ipynb`, selecione o kernel do ambiente virtual e execute as células.

> O arquivo `.env` guarda a senha do banco e **não** é enviado ao repositório (está no `.gitignore`).

## Consultas SQL

Cada consulta tem, no próprio arquivo, a pergunta de negócio que responde e as suas limitações.

### `faturamento_mensal.sql`

| Pergunta de negócio | Técnicas |
|---|---|
| Qual o faturamento total por mês? | `JOIN`, `SUM`, `GROUP BY`, `TO_CHAR` |

### `livros_mais_vendidos.sql`

| Pergunta de negócio | Técnicas |
|---|---|
| Quais livros geram mais faturamento? | CTE, `SUM`, `DENSE_RANK` |
| Quais autores vendem mais livros? | CTEs encadeadas, `SUM`, `DENSE_RANK`, `ROUND` |

### `comportamento_clientes.sql`

| Pergunta de negócio | Técnicas |
|---|---|
| Quanto cada cliente gastou no total? | `JOIN` de 3 tabelas, `SUM`, `GROUP BY` |
| Quais clientes nunca compraram? | `LEFT JOIN` com `IS NULL` |
| Quais os 5 clientes que mais compraram em valor? | `ORDER BY`, `LIMIT` |
| Quais as compras de cada cliente, da mais recente para a mais antiga? | `ROW_NUMBER` com `PARTITION BY` |
| Qual foi a última compra de cada cliente? | CTE, `ROW_NUMBER` |
| Qual o ticket médio de cada cliente? | `COUNT(DISTINCT)`, `SUM`, `ROUND` |
| Quantos clientes compraram uma única vez e quantos são recorrentes? | CTE, `CASE` |
| Como separar os clientes em grupos de alto, médio e baixo valor? | CTE, `NTILE`, `CASE` |
| De quantos em quantos dias cada cliente volta a comprar? | CTE, `LAG`, subtração de datas |

## Resultados

O notebook [`analise_vendas.ipynb`](visualizacoes/analise_vendas.ipynb) transforma as consultas em gráficos com pandas e matplotlib.

### Faturamento por mês

![Faturamento por mês](visualizacoes/graficos/faturamento_mensal.png)

Como o faturamento evolui ao longo do ano. Novembro e dezembro lideram.

### Top 10 livros por faturamento

![Top 10 livros por faturamento](visualizacoes/graficos/top_livros_faturamento.png)

Quais livros geram mais receita.

### Top 10 autores por quantidade vendida

![Top 10 autores por quantidade vendida](visualizacoes/graficos/top_autores_quantidade.png)

Quais autores vendem mais unidades. O ranking é por quantidade, não por valor.

### Top 5 clientes por valor gasto

![Top 5 clientes por valor gasto](visualizacoes/graficos/top_clientes_valor.png)

Quem são os clientes que mais compram em valor.

### Faturamento por segmento de cliente

![Faturamento por segmento de cliente](visualizacoes/graficos/segmentacao_clientes.png)

Quanto cada grupo (alto, médio e baixo valor) representa no faturamento. Os clientes são divididos em três grupos de mesmo tamanho, de acordo com o total gasto.

### Clientes recorrentes e de compra única

![Clientes recorrentes e de compra única](visualizacoes/graficos/clientes_recorrentes.png)

Que parcela dos clientes voltou a comprar.

## Conceitos praticados

- `INNER JOIN` e `LEFT JOIN` em cadeias de até quatro tabelas
- Funções de agregação (`SUM`, `COUNT`, `COUNT(DISTINCT)`, `ROUND`) com `GROUP BY`
- Funções janela: `ROW_NUMBER`, `DENSE_RANK`, `NTILE` e `LAG`, com `PARTITION BY`
- CTEs (`WITH`) para dividir consultas complexas em etapas legíveis
- `CASE` para classificar registros em categorias
- Funções de data (`TO_CHAR`, conversão de `timestamp` para `date`)
- Cargas idempotentes com `INSERT ... ON CONFLICT` e `WHERE NOT EXISTS`
- Integração entre Python e PostgreSQL com SQLAlchemy e pandas
- Visualização de dados com pandas e matplotlib
- Boas práticas: credenciais fora do código (`.env`), `requirements.txt` e `.gitignore`

## Melhorias futuras

- [ ] Transformar as análises mais usadas em `VIEW`s
- [ ] Adicionar tabelas de categoria e de estoque
- [ ] Visualizar vendas por estado e por forma de pagamento
- [ ] Analisar o desempenho das consultas com `EXPLAIN ANALYZE`
- [ ] Criar um dashboard interativo (por exemplo, com Metabase ou Power BI)

## Autora

**Mariana Mell Silva Caldas**
Estudante de Análise e Desenvolvimento de Sistemas na Católica
(Universidade Católica de Brasília).

*Todos os dados deste projeto são fictícios.*
