-- Consultas de negócio: livros e autores mais vendidos
-- Banco: vendas-livraria (PostgreSQL)
-- Tabelas: livros, itens_venda 
 
-- 1. Quais livros geram mais faturamento?
WITH faturamento_livro AS (
    SELECT
        livros.titulo,
        livros.autor,
        SUM(itens_venda.quantidade * itens_venda.preco_unitario) AS faturamento
    FROM livros
    INNER JOIN itens_venda ON itens_venda.livro_id = livros.id
    GROUP BY livros.id, livros.titulo, livros.autor
)
SELECT
    titulo,
    autor,
    faturamento,
    DENSE_RANK() OVER (ORDER BY faturamento DESC) AS ranking
FROM faturamento_livro
ORDER BY ranking;
 
 
-- 2. Autores que mais geram faturamento por valor
WITH vendas_autores AS (
    SELECT
        l.autor,
        SUM(iv.quantidade) AS total_livros_vendidos,
        SUM(iv.quantidade * iv.preco_unitario) AS faturamento
    FROM livros AS l
    INNER JOIN itens_venda AS iv ON iv.livro_id = l.id
    GROUP BY l.autor
),
 
ranking_autores AS (
    SELECT
        autor,
        total_livros_vendidos,
        faturamento,
        DENSE_RANK() OVER (ORDER BY total_livros_vendidos DESC) AS ranking
    FROM vendas_autores
)
 
SELECT
    ranking,
    autor,
    total_livros_vendidos,
    ROUND(faturamento, 2) AS faturamento
FROM ranking_autores
ORDER BY ranking;


--3. Livros que nunca foram vendidos

SELECT  
    titulo,
    autor
FROM livros
LEFT JOIN itens_venda AS iv ON iv.livro_id = livros.id
WHERE iv.id IS NULL;


-- inserindo mais dados com generate_series

SELECT
    current_database()   AS banco,
    current_user         AS usuario,
    inet_server_addr()   AS endereco,
    inet_server_port()   AS porta,
    (SELECT COUNT(*)
     FROM pg_tables
     WHERE schemaname NOT IN ('pg_catalog', 'information_schema')) AS qtd_tabelas;


     SELECT
    current_database() AS banco,
    (SELECT string_agg(tablename, ', ' ORDER BY tablename)
     FROM pg_tables
     WHERE schemaname = 'public') AS tabelas;


     SELECT * FROM clientes;  SELECT
    current_database() AS banco,
    inet_server_port() AS porta,
    (SELECT string_agg(tablename, ', ' ORDER BY tablename)
     FROM pg_tables
     WHERE schemaname = 'public') AS tabelas;