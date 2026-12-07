-- Consultas de exemplo sobre os dados fictícios de DB_estudioXXI.
-- Execute depois de criar o banco com DB_estudioXXI.sql.
USE DB_estudioXXI;
GO

-- 1. Faturamento de serviços por unidade: atendimentos, total cobrado e ticket médio.
SELECT
    b.nm_barbearia,
    COUNT(*)                              AS atendimentos,
    SUM(a.valor_total_cobrado)            AS faturamento_servicos,
    CAST(AVG(a.valor_total_cobrado) AS DECIMAL(14, 2)) AS ticket_medio
FROM dbo.ATENDIMENTO a
JOIN dbo.ALOCACAO   al ON al.id_alocacao = a.id_alocacao
JOIN dbo.BARBEARIA  b  ON b.id_barbearia = al.id_barbearia
GROUP BY b.nm_barbearia
ORDER BY faturamento_servicos DESC;
GO

-- 2. Serviços mais agendados e receita pelo preço aplicado na ocasião.
SELECT
    s.nm_servico,
    s.categoria_servico,
    COUNT(*)                 AS vezes_agendado,
    SUM(ia.preco_aplicado)   AS receita_preco_aplicado
FROM dbo.ITEM_AGENDAMENTO ia
JOIN dbo.OFERTA_SERVICO   o ON o.id_oferta  = ia.id_oferta
JOIN dbo.SERVICO          s ON s.id_servico = o.id_servico
GROUP BY s.nm_servico, s.categoria_servico
ORDER BY vezes_agendado DESC, receita_preco_aplicado DESC;
GO

-- 3. Contas a receber: valor devido, valor já recebido e origem (atendimento ou venda).
SELECT
    cr.id_conta_receber,
    CASE WHEN cr.id_atendimento IS NOT NULL THEN 'ATENDIMENTO' ELSE 'VENDA' END AS origem,
    cr.st_conta,
    cr.valor_devido,
    COALESCE(SUM(r.valor_recebido), 0) AS valor_recebido,
    COALESCE(SUM(r.valor_taxa), 0)     AS taxas_operadora
FROM dbo.CONTA_RECEBER cr
LEFT JOIN dbo.RECEBIMENTO r ON r.id_conta_receber = cr.id_conta_receber
GROUP BY cr.id_conta_receber, cr.id_atendimento, cr.st_conta, cr.valor_devido
ORDER BY cr.id_conta_receber;
GO

-- 4. Recebimentos por forma de pagamento, com o valor líquido das taxas.
SELECT
    r.forma_pagamento,
    COUNT(*)                                        AS recebimentos,
    SUM(r.valor_recebido)                           AS valor_bruto,
    SUM(r.valor_recebido - COALESCE(r.valor_taxa, 0)) AS valor_liquido
FROM dbo.RECEBIMENTO r
GROUP BY r.forma_pagamento
ORDER BY valor_bruto DESC;
GO

-- 5. Agenda por profissional: agendamentos concluídos, futuros e cancelados.
SELECT
    u.nm_usuario                                                     AS profissional,
    SUM(CASE WHEN ag.st_agendamento = 'CONCLUIDO' THEN 1 ELSE 0 END) AS concluidos,
    SUM(CASE WHEN ag.st_agendamento = 'AGENDADO'  THEN 1 ELSE 0 END) AS agendados,
    SUM(CASE WHEN ag.st_agendamento = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelados
FROM dbo.AGENDAMENTO ag
JOIN dbo.ALOCACAO    al ON al.id_alocacao = ag.id_alocacao
JOIN dbo.USUARIO     u  ON u.id_usuario   = al.id_funcionario
GROUP BY u.nm_usuario
ORDER BY concluidos DESC;
GO
