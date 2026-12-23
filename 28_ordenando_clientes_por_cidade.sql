-- PROJETO: COLIBRI STORE
-- ETAPA 28: ORDENANDO CLIENTES POR CIDADE

SELECT
    nome AS cliente,
    cidade,
    estado
FROM clientes
ORDER BY cidade ASC, nome ASC;