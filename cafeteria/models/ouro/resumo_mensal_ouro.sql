select
    date_trunc(a.data_venda, month) as mes,
    count(case when a.status = 'concluida' then 1 end) as vendas_concluidas,
    count(case when a.status = 'cancelada' then 1 end) as vendas_canceladas,
    sum(case when a.status = 'concluida' then a.quantidade * b.preco else 0 end) as faturamento,
    sum(case when a.status = 'concluida' then a.quantidade * (b.preco - b.custo) else 0 end) as lucro,
    round(safe_divide(
        sum(case when a.status = 'concluida' then a.quantidade * b.preco else 0 end),
        count(case when a.status = 'concluida' then 1 end)
    ), 2) as ticket_medio,
    round(100 * safe_divide(
        sum(case when a.status = 'concluida' then a.quantidade * (b.preco - b.custo) else 0 end),
        sum(case when a.status = 'concluida' then a.quantidade * b.preco else 0 end)
    ), 1) as margem_pct
from {{ ref('vendas_prata') }} as a
join {{ ref('produtos_prata') }} as b
    on a.id_produto = b.id_produto
group by mes
order by mes