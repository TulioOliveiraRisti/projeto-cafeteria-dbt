select distinct

    id_venda,
    data_venda,
    id_loja,
    id_produto,
    quantidade,
    lower(trim(forma_pagamento)) as forma_pagamento,
        case
        when lower(trim(status)) in ('concluida', 'concluido') then 'concluida'
        else lower(trim(status))
    end as status
    
from {{ source('cafeteria', 'vendas_bronze') }}