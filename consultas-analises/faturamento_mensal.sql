-- Consultas de negócio: faturamento
-- Banco: vendas-livraria (PostgreSQL)
-- Tabelas: venda, itens_venda

-- 1. Faturamento total por mês
    TO_CHAR(venda.data_compra, 'YYYY-MM') AS mes,
    SUM(itens_venda.quantidade * itens_venda.preco_unitario) AS faturamento
FROM venda
JOIN itens_venda ON itens_venda.venda_id = venda.id
GROUP BY TO_CHAR(venda.data_compra, 'YYYY-MM')
ORDER BY mes;
 