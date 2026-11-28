-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 1 - Frequência de Manutenção por Equipamento
USE manutencao_industria;

SELECT e.nome AS equipamento,
       COUNT(o.id_om) AS total_manutencoes,
       COUNT(CASE WHEN tm.descricao = 'Preventiva' THEN 1 END) AS preventivas,
       COUNT(CASE WHEN tm.descricao = 'Corretiva' THEN 1 END) AS corretivas
FROM EQUIPAMENTO e
LEFT JOIN ORDEM_MANUTENCAO o ON o.id_equipamento = e.id_equipamento
LEFT JOIN TIPO_MANUTENCAO tm ON tm.id_tipo_manutencao = o.id_tipo_manutencao
GROUP BY e.id_equipamento, e.nome
ORDER BY total_manutencoes DESC, e.nome;