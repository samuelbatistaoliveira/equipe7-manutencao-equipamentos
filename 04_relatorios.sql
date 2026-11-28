USE manutencao_industria;

-- RELATÓRIO 1 - Frequência de Manutenção por Equipamento
SELECT e.nome AS equipamento,
       COUNT(o.id_om) AS total_manutencoes,
       COUNT(CASE WHEN tm.descricao = 'Preventiva' THEN 1 END) AS preventivas,
       COUNT(CASE WHEN tm.descricao = 'Corretiva' THEN 1 END) AS corretivas
FROM EQUIPAMENTO e
LEFT JOIN ORDEM_MANUTENCAO o ON o.id_equipamento = e.id_equipamento
LEFT JOIN TIPO_MANUTENCAO tm ON tm.id_tipo_manutencao = o.id_tipo_manutencao
GROUP BY e.id_equipamento, e.nome
ORDER BY total_manutencoes DESC, e.nome;


-- RELATÓRIO 2 - Custos de Manutenção por Técnico (somente concluídas)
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


-- RELATÓRIO 3 - Equipamentos com Maior Frequência de Falhas
SELECT e.nome AS equipamento,
       l.nome AS nome_local,
       e.data_aquisicao AS aquisicao,
       COUNT(*) AS total_falhas
FROM EQUIPAMENTO e
JOIN LOCAL_OPERACAO l ON l.id_local = e.id_local
JOIN ORDEM_MANUTENCAO o ON o.id_equipamento = e.id_equipamento
JOIN TIPO_MANUTENCAO tm ON tm.id_tipo_manutencao = o.id_tipo_manutencao
WHERE tm.descricao = 'Corretiva'
GROUP BY e.id_equipamento, e.nome, l.nome, e.data_aquisicao
ORDER BY total_falhas DESC, e.nome;


-- RELATÓRIO 4 - Manutenções Pendentes e Custos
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


-- RELATÓRIO 5 - MTBF (Tempo Médio Entre Falhas) por Equipamento
SELECT equipamento,
       ROUND(AVG(dias_desde_falha_anterior), 1) AS mtbf_dias
FROM (SELECT e.id_equipamento,
             e.nome AS equipamento,
             DATEDIFF(o.data_solicitacao,
                      LAG(o.data_solicitacao) OVER (PARTITION BY o.id_equipamento
                                                    ORDER BY o.data_solicitacao)
                     ) AS dias_desde_falha_anterior
      FROM ORDEM_MANUTENCAO o
      JOIN EQUIPAMENTO e ON e.id_equipamento = o.id_equipamento
      JOIN TIPO_MANUTENCAO tm ON tm.id_tipo_manutencao = o.id_tipo_manutencao
      WHERE tm.descricao = 'Corretiva') falhas
WHERE dias_desde_falha_anterior IS NOT NULL
GROUP BY id_equipamento, equipamento
ORDER BY mtbf_dias;


-- RELATÓRIO 6 - Custo Total de Propriedade (TCO) por Equipamento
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