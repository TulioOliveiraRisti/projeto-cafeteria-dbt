select
    l.nome_loja,
    l.cidade,
    count(f.id_venda) as vendas,
    coalesce(sum(f.receita), 0) as faturamento,
    coalesce(sum(f.lucro), 0) as lucro,
    round(coalesce(safe_divide(sum(f.receita), count(f.id_venda)), 0), 2) as ticket_medio,
    case
        when count(f.id_venda) = 0 then 'sem vendas'
        when sum(f.receita) >= 500 then 'destaque'
        else 'normal'
    end as classificacao
from {{ ref('lojas_prata') }} as l
left join {{ ref('fato_vendas_ouro') }} as f
    on l.id_loja = f.id_loja
group by l.nome_loja, l.cidade
order by faturamento desc