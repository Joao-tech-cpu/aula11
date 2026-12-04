-- Mostrar todos os clientes
select * from cliente;

-- Mostrar todos os produtos
select * from produto;

-- Mostrar somente as bebidas
select * from produto
where categoria = 'Bebida';

-- Mostrar produtos com preço maior que R$10,00
select nome, categoria, preco
from produto
where preco > 10;

-- organizar produtos do mais barato para o mais caro
select nome, categoria, preco
from produto
order by preco asc;

-- mostrar clientes de Santa Rita do Passa Quatro
select * from cliente
where cidade = 'Santa Rita do Passa Quatro';

-- Mostrar pedidos finalizados
select * from pedido
where situacao = 'Finalizado';

-- Contar produtos por categoria
select categoria,
count(*) as quantidade_produtos
from produto
group by categoria;

-- Calcular o preço medio por categoria
select categoria,
round(AVG(preco), 2) as preco_medio
from produto
group by categoria;

-- Calcular o menor e maior preco das categorias
select categoria,
min(preco) as menor_preco,
max(preco) as maior_preco
from produto
group by categoria;

-- Contar clientes por cidade
select cidade, count(*) as quantidade_clientes
from cliente
group by cidade;

-- contar pedidos por situação
select situacao,
count(*) from pedido
group by situacao;

-- calcular o faturamento por dia
select 
date(data_pedido) as dia,
count(*) as quantidade_pedidos,
sum(valor_total) as faturamento
from pedido
where situacao = 'Finalizado'
group by date(data_pedido)
order by dia

