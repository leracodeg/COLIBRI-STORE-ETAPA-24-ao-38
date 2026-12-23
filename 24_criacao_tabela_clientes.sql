-- PROJETO: COLIBRI STORE
-- ETAPA 24: CRIAÇÃO DA TABELA CLIENTES

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150),
    telefone VARCHAR(20),
    cidade VARCHAR(100),
    estado CHAR(2)
);