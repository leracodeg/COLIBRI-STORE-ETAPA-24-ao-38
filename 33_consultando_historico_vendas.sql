
-- PROJETO: COLIBRI STORE
-- ETAPA 33: CONSULTANDO O HISTORICO DE VENDAS

SELECT
    vendas.id AS venda,
    clientes.nome AS cliente,
    vendas.data_venda,
    produtos.nome AS produto,
    itens_venda.quantidade,
    itens_venda.preco_unitario,
    (itens_venda.quantidade * itens_venda.preco_unitario) AS subtotal,
    vendas.valor_total
FROM vendas
INNER JOIN clientes
    ON vendas.cliente_id = clientes.id
INNER JOIN itens_venda
    ON vendas.id = itens_venda.venda_id
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
ORDER BY vendas.id, produtos.nome;
