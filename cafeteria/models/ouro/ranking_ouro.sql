select
    rank() over (order by coalesce(sum(f.receita), 0) desc) as posicao,
    p.nome_produto,
    p.categoria,
    coalesce(sum(f.quantidade), 0) as unidades,
    coalesce(sum(f.receita), 0) as faturamento,
    coalesce(sum(f.lucro), 0) as lucro
from {{ ref('produtos_prata') }} as p
left join {{ ref('fato_vendas_ouro') }} as f
    on p.id_produto = f.id_produto
group by p.nome_produto, p.categoria
order by posicao