-- =====================================================================
-- Consultas de negócio: análise de clientes
-- Banco: vendas-livraria (PostgreSQL)
-- Tabelas: clientes, venda, itens_venda
-- =====================================================================


-- 1. Quanto cada cliente gastou no total?
SELECT
    c.id,
    c.nome,
    SUM(iv.quantidade * iv.preco_unitario) AS total_gasto
FROM clientes c
JOIN venda v ON v.cliente_id = c.id
JOIN itens_venda iv ON iv.venda_id = v.id
GROUP BY c.id, c.nome
ORDER BY total_gasto DESC;


-- 2. Quais clientes nunca compraram?
-- LEFT JOIN mantém todos os clientes; os sem venda ficam com v.id NULL.
SELECT c.id, c.nome
FROM clientes c
LEFT JOIN venda v ON v.cliente_id = c.id
WHERE v.id IS NULL;


-- 3. Quais são os 5 clientes que mais compraram em valor?
-- Mesmo ranking da consulta 1, limitado aos cinco maiores.
SELECT
    c.id,
    c.nome,
    SUM(iv.quantidade * iv.preco_unitario) AS total_gasto
FROM clientes c
JOIN venda v ON v.cliente_id = c.id
JOIN itens_venda iv ON iv.venda_id = v.id
GROUP BY c.id, c.nome
ORDER BY total_gasto DESC
LIMIT 5;


-- 4. Quais são as compras de cada cliente, da mais recente para a mais antiga?
-- PARTITION BY c.id reinicia a numeração a cada cliente.
SELECT
    c.id,
    c.nome,
    v.data_compra,
    ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY v.data_compra DESC) AS ordem
FROM clientes c
JOIN venda v ON v.cliente_id = c.id;


-- 5. Qual foi a última compra de cada cliente?
-- A CTE é necessária porque função janela não pode ser usada no WHERE.
WITH compras AS (
    SELECT
        c.id,
        c.nome,
        v.data_compra,
        ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY v.data_compra DESC) AS ordem
    FROM clientes c
    JOIN venda v ON v.cliente_id = c.id
)
SELECT id, nome, data_compra
FROM compras
WHERE ordem = 1
ORDER BY data_compra DESC;


-- 6. Qual o ticket médio de cada cliente (gasto médio por compra)?
-- COUNT(DISTINCT v.id) conta vendas, não itens: sem o DISTINCT, uma venda
-- com 3 livros seria contada 3 vezes.
SELECT
    c.id,
    c.nome,
    COUNT(DISTINCT v.id) AS qtd_compras,
    SUM(iv.quantidade * iv.preco_unitario) AS total_gasto,
    ROUND(SUM(iv.quantidade * iv.preco_unitario) / COUNT(DISTINCT v.id), 2) AS ticket_medio
FROM clientes c
JOIN venda v ON v.cliente_id = c.id
JOIN itens_venda iv ON iv.venda_id = v.id
GROUP BY c.id, c.nome
ORDER BY total_gasto DESC;


-- 7. Quantos clientes compraram só uma vez e quantos voltaram a comprar?
-- Considera apenas clientes que já compraram (parte da tabela venda).
WITH compras_por_cliente AS (
    SELECT cliente_id, COUNT(*) AS qtd_compras
    FROM venda
    GROUP BY cliente_id
)
SELECT
    CASE
        WHEN qtd_compras = 1 THEN 'Compra única'
        ELSE 'Recorrente'
    END AS tipo_recorrencia,
    COUNT(*) AS qtd_clientes
FROM compras_por_cliente
GROUP BY tipo_recorrencia;


-- 8. Como separar os clientes em três grupos de valor (alto, médio e baixo)?
-- NTILE divide por posição (terços), não por faixas fixas de valor.
-- O id no ORDER BY desempata clientes com o mesmo total e estabiliza o resultado.
WITH gasto AS (
    SELECT
        c.id,
        c.nome,
        SUM(iv.quantidade * iv.preco_unitario) AS total_gasto
    FROM clientes c
    JOIN venda v ON v.cliente_id = c.id
    JOIN itens_venda iv ON iv.venda_id = v.id
    GROUP BY c.id, c.nome
)
SELECT
    id,
    nome,
    total_gasto,
    CASE NTILE(3) OVER (ORDER BY total_gasto DESC, id)
        WHEN 1 THEN 'Alto valor'
        WHEN 2 THEN 'Médio valor'
        ELSE 'Baixo valor'
    END AS segmento
FROM gasto
ORDER BY total_gasto DESC;


-- 9. De quantos em quantos dias cada cliente volta a comprar?
-- LAG traz a data da compra anterior do mesmo cliente (ordem crescente).
-- A primeira compra de cada cliente não tem anterior (NULL) e fica de fora;
-- clientes com uma única compra não aparecem.
WITH compras AS (
    SELECT
        c.id,
        c.nome,
        v.data_compra,
        LAG(v.data_compra) OVER (
            PARTITION BY c.id
            ORDER BY v.data_compra
        ) AS compra_anterior
    FROM clientes c
    JOIN venda v ON v.cliente_id = c.id
)
SELECT
    id,
    nome,
    data_compra,
    compra_anterior,
    data_compra::date - compra_anterior::date AS dias_entre_compras
FROM compras
WHERE compra_anterior IS NOT NULL
ORDER BY id, data_compra;
