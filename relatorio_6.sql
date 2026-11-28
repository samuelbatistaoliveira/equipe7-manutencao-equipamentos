-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 6 - Custo Total de Propriedade (TCO) por Equipamento
USE manutencao_industria;

SELECT e.nome AS equipamento,
       e.custo_aquisicao,
       IFNULL(mo.custo_mo, 0) + IFNULL(pc.custo_pecas, 0) AS custo_manutencao,
       e.custo_aquisicao + IFNULL(mo.custo_mo, 0) + IFNULL(pc.custo_pecas, 0) AS tco
FROM EQUIPAMENTO e
LEFT JOIN (SELECT id_equipamento,
                  SUM(custo_mao_obra) AS custo_mo
           FROM ORDEM_MANUTENCAO
           GROUP BY id_equipamento) mo ON mo.id_equipamento = e.id_equipamento
LEFT JOIN (SELECT o.id_equipamento,
                  SUM(op.quantidade * op.custo_unitario_aplicado) AS custo_pecas
           FROM OM_PECA op
           JOIN ORDEM_MANUTENCAO o ON o.id_om = op.id_om
           GROUP BY o.id_equipamento) pc ON pc.id_equipamento = e.id_equipamento
ORDER BY tco DESC;