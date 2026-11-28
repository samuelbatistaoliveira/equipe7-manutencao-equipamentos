-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 4 - Manutenções Pendentes e Custos
USE manutencao_industria;

SELECT o.id_om AS om,
       o.data_solicitacao,
       e.nome AS equipamento,
       t.nome AS tecnico,
       o.custo_mao_obra + IFNULL(p.custo_pecas, 0) AS custo_estimado_total
FROM ORDEM_MANUTENCAO o
JOIN EQUIPAMENTO e ON e.id_equipamento = o.id_equipamento
JOIN TECNICO t ON t.id_tecnico = o.id_tecnico
LEFT JOIN (SELECT id_om,
                  SUM(quantidade * custo_unitario_aplicado) AS custo_pecas
           FROM OM_PECA
           GROUP BY id_om) p ON p.id_om = o.id_om
WHERE o.status = 'pendente'
ORDER BY o.data_solicitacao, o.id_om;