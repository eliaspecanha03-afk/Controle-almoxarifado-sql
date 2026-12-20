USE db_obra_certa;

-- 1. Total de movimentacoes por material (LEFT JOIN + GROUP BY)
-- Lista todos os materiais cadastrados, mesmo os sem movimentacao
SELECT
    mat.nome_material AS material,
    COUNT(m.id_movimentacao) AS total_movimentacoes
FROM MATERIAL mat
LEFT JOIN MOVIMENTACAO m
    ON mat.id_material = m.id_material
GROUP BY mat.id_material, mat.nome_material;

-- 2. Relatorio completo de movimentacoes (INNER JOIN com 5 tabelas)
SELECT
    m.id_movimentacao,
    m.data_hora,
    m.tipo_movimentacao,
    mat.nome_material AS material,
    cat.nome_categoria AS categoria,
    m.quantidade,
    col.nome_colaborador AS colaborador,
    o.nome_obra AS obra,
    m.observacao
FROM MOVIMENTACAO m
INNER JOIN MATERIAL mat ON m.id_material = mat.id_material
INNER JOIN CATEGORIA cat ON mat.id_categoria = cat.id_categoria
INNER JOIN COLABORADOR col ON m.id_colaborador = col.id_colaborador
INNER JOIN OBRA o ON m.id_obra = o.id_obra
ORDER BY m.data_hora DESC;
