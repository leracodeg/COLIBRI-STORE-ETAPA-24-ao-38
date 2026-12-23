
-- PROJETO: COLIBRI STORE
-- ETAPA 34: CONSULTANDO VENDAS COM DADOS DOS CLIENTES

SELECT
    vendas.id AS numero_venda,
    clientes.nome AS nome_cliente,
    clientes.email,
    clientes.cidade,
    clientes.estado,
    vendas.data_venda,
    vendas.valor_total
FROM vendas
INNER JOIN clientes
    ON vendas.cliente_id = clientes.id
ORDER BY vendas.id ASC;
