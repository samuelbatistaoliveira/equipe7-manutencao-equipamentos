-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 5 - MTBF (Tempo Médio Entre Falhas) por Equipamento
USE manutencao_industria;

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