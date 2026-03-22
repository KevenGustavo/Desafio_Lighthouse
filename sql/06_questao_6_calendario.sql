-- QUESTÃO 6 - Dimensão de Calendário
-- Objetivo: Corrigir o viés da média de vendas, garantindo que dias em que a loja abriu mas não vendeu nada puxem a média para baixo (valor = 0).

with dim_calendario as(
	-- Geração contínua de datas para servir como estrutura do cruzamento
	select 
		series_datas::date as data_cld,
		-- Extração do dia da semana independente do idioma do postgre
		case extract(ISODOW from series_datas)
			when 1 then 'Segunda-feira'
            when 2 then 'Terça-feira'
            when 3 then 'Quarta-feira'
            when 4 then 'Quinta-feira'
            when 5 then 'Sexta-feira'
            when 6 then 'Sábado'
            when 7 then 'Domingo'
        end as dia_semana
  	from generate_series('2023-01-01','2024-12-31','1 day'::interval) as series_datas
),

vendas_diarias as(
	-- PASSO 1: O LEFT JOIN garante que os dias sem vendas retornem NULL.
	select
		dc.data_cld,
		dc.dia_semana, 
		-- O COALESCE transforma NULL em 0 antes da soma diária.
		sum(coalesce(vd.total, 0)) as total_vendas_dia
	from dim_calendario dc 
	left join vendas vd on dc.data_cld = vd.sale_date
	group by dc.data_cld, dc.dia_semana
)

-- PASSO 2: Agora tira-se a média das somas diárias agrupando pelo Dia da Semana geral
select
	dia_semana,
	round(avg(total_vendas_dia)::numeric,2) as media_vendas
from vendas_diarias
group by dia_semana
order by media_vendas asc

