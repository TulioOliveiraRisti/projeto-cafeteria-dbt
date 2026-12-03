select
    a.id_venda,
    a.data_venda,
    a.quantidade,
    a.forma_pagamento,
    date_trunc(a.data_venda, month) as mes,
    a.id_loja,
    b.nome_loja,
    b.cidade,
    c.id_produto,
    c.nome_produto,
    c.categoria,
    c.preco,
    c.custo,
    a.quantidade * c.preco as receita,
    a.quantidade * c.custo as custo_total,
    a.quantidade * (c.preco - c.custo) as lucro
from {{ ref('vendas_prata') }} as a
join {{ ref('lojas_prata') }} as b
    on a.id_loja = b.id_loja
join {{ ref('produtos_prata') }} as c
    on a.id_produto = c.id_produto
where a.status = 'concluida'