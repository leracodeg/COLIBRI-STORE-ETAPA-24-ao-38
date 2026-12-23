
-- PROJETO: COLIBRI STORE
-- ETAPA 38: RELATORIO GERAL DE VENDAS

SELECT
    vendas.id AS numero_venda,
    clientes.nome AS cliente,
    clientes.cidade,
    produtos.nome AS produto,
    itens_venda.quantidade,
    itens_venda.preco_unitario,
    (itens_venda.quantidade * itens_venda.preco_unitario) AS subtotal,
    vendas.valor_total AS total_venda,
    vendas.data_venda
FROM vendas
INNER JOIN clientes
    ON vendas.cliente_id = clientes.id
INNER JOIN itens_venda
    ON vendas.id = itens_venda.venda_id
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
ORDER BY vendas.id ASC, produtos.nome ASC;
