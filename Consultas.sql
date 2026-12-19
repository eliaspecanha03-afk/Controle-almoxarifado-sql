USE db_obra_certa;

SELECT
    mat.nome_material AS material,
    COUNT(m.id_movimentacao) AS total_movimentacoes
FROM MATERIAL mat
LEFT JOIN MOVIMENTACAO m
    ON mat.id_material = m.id_material
GROUP BY mat.id_material, mat.nome_material;