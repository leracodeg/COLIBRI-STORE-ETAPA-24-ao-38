-- PROJETO: COLIBRI STORE
-- ETAPA 30: CRIAÇÃO DA TABELA ITENS_VENDA

CREATE TABLE itens_venda (
    id SERIAL PRIMARY KEY,
    venda_id INTEGER NOT NULL,
    produto_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_itens_venda_vendas
        FOREIGN KEY (venda_id)
        REFERENCES vendas(id),

    CONSTRAINT fk_itens_venda_produtos
        FOREIGN KEY (produto_id)
        REFERENCES produtos(id)
);