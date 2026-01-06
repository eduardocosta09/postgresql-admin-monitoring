INSERT INTO clientes (nome, email, data_cadastro)
SELECT 'Cliente ' || g, 'cliente' || g || '@email.com', CURRENT_DATE - (random() * 1000)::int
FROM generate_series(1, 50000) g;

INSERT INTO produtos (nome, categoria, preco)
SELECT 'Produto ' || g, 'Categoria ' || (g % 10), round((random() * 500)::numeric, 2)
FROM generate_series(1, 5000) g;

INSERT INTO vendas (cliente_id, data_venda, valor_total)
SELECT (random() * 50000)::int + 1, NOW() - (random() * INTERVAL '365 days'), round((random() * 2000)::numeric, 2)
FROM generate_series(1, 300000);
