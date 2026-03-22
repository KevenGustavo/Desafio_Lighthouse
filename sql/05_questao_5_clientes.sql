-- QUESTÃO 5 - Análise de Clientes (Ranking de Elite)
-- Objetivo: Filtrar os 10 clientes mais valiosos e diversificados e descobrir qual categoria eles mais consomem.

WITH base_vendas AS (
    -- Unificação da base de vendas com a categoria limpa e consolidada do produto
    SELECT 
        vd.id as id_venda,
        vd.id_client,
        vd.qtd,
        vd.total,
        pd.actual_category as categoria
    FROM vendas vd
    JOIN produtos pd ON vd.id_product = pd.code 
),

metricas_clientes AS (
    -- Cálculo do Ticket Médio e Diversidade utilizando agregações por cliente
    SELECT 
        id_client,
        SUM(total) as faturamento_total,
        COUNT(id_venda) as frequencia,
        (SUM(total) / COUNT(id_venda)) as ticket_medio,
        COUNT(DISTINCT categoria) as diversidade_categorias
    FROM base_vendas
    GROUP BY id_client
),

top_10_clientes AS (
    -- Filtro de Negócio: Diversidade >= 3 e ranking pelo maior Ticket Médio
    SELECT 
        id_client,
        ticket_medio,
        diversidade_categorias
    FROM metricas_clientes
    WHERE diversidade_categorias >= 3
    ORDER BY ticket_medio DESC, id_client ASC
    LIMIT 10
),

categoria_campea AS (
    SELECT 
        bv.categoria as categoria_mais_vendida,
        SUM(bv.qtd) as quantidade_total_itens
    FROM base_vendas bv
    JOIN top_10_clientes top ON bv.id_client = top.id_client
    GROUP BY bv.categoria
    ORDER BY quantidade_total_itens DESC
    LIMIT 1
)

-- O CROSS JOIN gera uma visão unificada das informações
SELECT 
    top.id_client,
    top.ticket_medio,
    top.diversidade_categorias,
    cc.categoria_mais_vendida,
    cc.quantidade_total_itens
FROM top_10_clientes top
CROSS JOIN categoria_campea cc
ORDER BY top.ticket_medio DESC;