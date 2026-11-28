-- Cenário 7 - Sistema de Gerenciamento de Manutenção de Equipamentos
-- RELATÓRIO 3 - Equipamentos com Maior Frequência de Falhas
USE manutencao_industria;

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