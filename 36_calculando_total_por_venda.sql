
-- PROJETO: COLIBRI STORE
-- ETAPA 36: CALCULANDO O TOTAL POR VENDA

SELECT
    vendas.id AS numero_venda,
    clientes.nome AS cliente,
    SUM(itens_venda.quantidade * itens_venda.preco_unitario) AS total_calculado,
    vendas.valor_total AS total_registrado
FROM vendas
INNER JOIN clientes
    ON vendas.cliente_id = clientes.id
INNER JOIN itens_venda
    ON vendas.id = itens_venda.venda_id
GROUP BY
    vendas.id,
    clientes.nome,
    vendas.valor_total
ORDER BY vendas.id ASC;
