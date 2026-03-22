-- QUESTÃO 4 - Dados Públicos (Cálculo de Prejuízo Financeiro)
-- Objetivo: Descobrir o prejuízo real cruzando vendas em BRL com custos em USD e a cotação exata do dia.

with base_cruzada as(
	select 
		vd.id as venda_id,
		vd.id_product as produto_id,
		c.product_name as produto_nome,
		vd.total as receita_venda,
		vd.sale_date as data_venda,
		-- Cálculo do Custo em BRL: Qtd * Custo_USD * Cotação_Dia
        -- O COALESCE garante que, se faltar cotação no início da base, pegamos a primeira disponível.
		(vd.qtd * c.usd_price * COALESCE(cambio.cotacao_media, 
			(SELECT MIN(cotacao_media) FROM cotacao_bcb WHERE data = (SELECT MIN(data) FROM cotacao_bcb)))
		) as custo_brl
	from vendas vd 
	--Primeiro Lateral Join: Traz o custo do produto vigente NA DATA da venda (ou o mais recente antes dela)
	left join lateral(
		select usd_price, product_name
		from custos_importacao ci 
		where ci.product_id = vd.id_product  
		and ci.start_date <= vd.sale_date
		order by ci.start_date desc
		limit 1
	) c on true
	-- Segundo Lateral Join: Traz a cotação do dólar exata do dia da venda (ou a do último dia útil anterior)
	left join lateral (
		select cotacao_media
		from cotacao_bcb cb
		where cb.data <= vd.sale_date
		order by cb.data desc
		limit 1
	) cambio on true
),

dados_agregados as(
	-- Agregação das métricas financeiras agrupadas por produto
	select
		produto_id,
	  	produto_nome,
		sum(receita_venda) as receita_total,
		sum(custo_brl) as custo_total,
		-- Regra de negócio: Prejuízo só existe quando o custo total supera a receita total da transação.
		sum(case
				 when custo_brl > receita_venda then (custo_brl - receita_venda)
				 else 0
			end) as prejuizo_total
	from base_cruzada
	group by produto_id,produto_nome
)

select produto_id, produto_nome, receita_total, prejuizo_total,
(prejuizo_total/receita_total) * 100 as percentual_perda
from dados_agregados
order by prejuizo_total desc

