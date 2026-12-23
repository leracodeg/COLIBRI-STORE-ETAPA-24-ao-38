-- PROJETO: COLIBRI STORE
-- ETAPA 27: CONSULTANDO CLIENTES POR ESTADO

SELECT
    nome AS cliente,
    cidade,
    estado
FROM clientes
WHERE estado = 'PR'
ORDER BY nome ASC;