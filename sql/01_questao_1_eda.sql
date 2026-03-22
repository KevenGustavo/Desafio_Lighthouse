-- QUESTÃO 1 - Análise Exploratória de Dados (EDA)
-- Objetivo: Extrair métricas gerais e diagnosticar a saúde da base de vendas bruta.

with vendas_data_tratada as (
	-- Tratamento inicial para o problema de formatos mistos de data ('DD-MM-YYYY' vs 'YYYY-MM-DD')
	select 
		total,
		case
			when sale_date like '__-%' then TO_DATE(sale_date, 'DD-MM-YYYY')
			else TO_DATE(sale_date, 'YYYY-MM-DD')
		end as data_tratada
	from vendas_raw
)

select
	(select count(*)from information_schema.columns WHERE table_name = 'vendas') as "Número de Colunas da Tabela",
	count(*) as "Número de Linhas da Tabela",
	min(total) as "Valor Mínimo de Total",
	max(total) as "Valor Máximo de Total",
	avg(total) as "Valor Médio de Total",
	min(data_tratada) as "Data Mínima",
	max(data_tratada) as "Data Máxima"
from vendas_data_tratada