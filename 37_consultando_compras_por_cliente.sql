
-- PROJETO: COLIBRI STORE
-- ETAPA 37: CONSULTANDO COMPRAS POR CLIENTE

SELECT
    clientes.id AS id_cliente,
    clientes.nome AS cliente,
    COUNT(vendas.id) AS quantidade_compras,
    SUM(vendas.valor_total) AS total_gasto
FROM clientes
INNER JOIN vendas
    ON clientes.id = vendas.cliente_id
GROUP BY
    clientes.id,
    clientes.nome
ORDER BY total_gasto DESC;
