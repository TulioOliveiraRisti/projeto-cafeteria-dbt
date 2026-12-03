select

id_loja,
initcap(trim(nome_loja)) as nome_loja,
initcap(trim(cidade)) as cidade,
data_abertura

from {{ source('cafeteria', 'lojas_bronze') }}