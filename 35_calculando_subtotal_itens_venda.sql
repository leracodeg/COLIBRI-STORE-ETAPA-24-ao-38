
-- PROJETO: COLIBRI STORE
-- ETAPA 35: CALCULANDO SUBTOTAL DOS ITENS VENDIDOS

SELECT
    vendas.id AS numero_venda,
    produtos.nome AS produto,
    itens_venda.quantidade,
    itens_venda.preco_unitario,
    (itens_venda.quantidade * itens_venda.preco_unitario) AS subtotal
FROM itens_venda
INNER JOIN vendas
    ON itens_venda.venda_id = vendas.id
INNER JOIN produtos
    ON itens_venda.produto_id = produtos.id
ORDER BY vendas.id ASC;
