select

id_produto,
initcap(trim(nome_produto)) as nome_produto,
lower(trim(categoria)) as categoria,
preco,
custo

from {{ source('cafeteria', 'produtos_bronze') }}