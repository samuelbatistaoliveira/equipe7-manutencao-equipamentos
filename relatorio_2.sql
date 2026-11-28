-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 2 - Custos de Manutenção por Técnico (somente concluídas)
USE manutencao_industria;

SELECT t.nome AS tecnico,
       SUM(o.custo_mao_obra) AS custo_mo,
       SUM(IFNULL(p.custo_pecas, 0)) AS custo_pecas,
       SUM(o.custo_mao_obra + IFNULL(p.custo_pecas, 0)) AS custo_geral
FROM TECNICO t
JOIN ORDEM_MANUTENCAO o ON o.id_tecnico = t.id_tecnico
LEFT JOIN (SELECT id_om,
                  SUM(quantidade * custo_unitario_aplicado) AS custo_pecas
           FROM OM_PECA
           GROUP BY id_om) p ON p.id_om = o.id_om
WHERE o.status = 'concluida'
GROUP BY t.id_tecnico, t.nome
ORDER BY custo_geral DESC;