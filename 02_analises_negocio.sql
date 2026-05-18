--Clientes por cidade
SELECT 
    cidade,
    COUNT(*) AS total_clientes
FROM clientes
GROUP BY cidade
ORDER BY total_clientes DESC;

--Clientes que mais compram 
SELECT 
    c.nome,
    COUNT(p.id_pedido) AS total_pedidos
FROM clientes AS c
JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
GROUP BY c.nome
ORDER BY total_pedidos DESC;

--Faturamento total
SELECT 
    SUM(valor_pago) AS faturamento_total
FROM pagamentos;

-- Vendas mensais 
SELECT
	TO_CHAR(data_pedido, 'YYYY-MM') AS mes,
	COUNT (*) AS total_pedidos
FROM pedidos p 
GROUP BY TO_CHAR(data_pedido, 'YYYY-MM')
ORDER BY mes;

-- Faturamento por mês 
SELECT 
	TO_CHAR(p.data_pedido, 'YYYY-MM') AS mes,
	SUM(pg.valor_pago) AS faturamento_mensal
FROM pedidos AS p
JOIN pagamentos AS pg
ON p.id_pedido = pg.id_pedido 
GROUP BY TO_CHAR(P.data_pedido, 'YYYY-MM')
ORDER BY mes;

-- Produtos mais vendidos
SELECT
	pr.nome, 
	SUM(ip.quantidade) AS total_vendido
FROM produtos AS pr 
JOIN itens_pedido ip
ON pr.id_produto = ip.id_produto 
GROUP BY pr.nome
ORDER BY total_vendido DESC;

-- Produtos com baixo estoque 
SELECT nome, estoque
FROM produtos p 
WHERE estoque < 10
ORDER BY estoque ASC;

-- Faturamento por produto
SELECT pr.nome,
	SUM (ip.quantidade * ip.preco_unitario) AS faturamento_produto
FROM produtos AS pr 
JOIN itens_pedido ip 
ON pr.id_produto = ip.id_produto 
GROUP BY pr.nome
ORDER BY faturamento_produto DESC;

-- Ticket médio geral
SELECT
	AVG (p.valor_pago) AS ticket_medio
FROM pagamentos p;

-- Ticket médio por cliente
SELECT c.nome,
	AVG (p2.valor_pago) AS ticket_medio_cliente
FROM clientes c 
JOIN pedidos p 
ON c.id_cliente = p.id_cliente 
JOIN pagamentos p2 
ON p.id_pedido = p2.id_pedido 
GROUP BY c.nome 
ORDER BY ticket_medio_cliente DESC;

-- Faturamento por cidade
SELECT 
	c.cidade,
	SUM(p2.valor_pago) AS faturamento_total
FROM clientes c 
JOIN pedidos p 
ON c.id_cliente = p.id_cliente 
JOIN pagamentos p2 
ON p.id_pedido = p2.id_pedido 
GROUP BY c.cidade 
ORDER BY faturamento_total DESC;

-- Pedido por status
SELECT
	status, 
	COUNT(*) AS total_pedidos
FROM pedidos p	
GROUP BY status
ORDER BY total_pedidos DESC; 