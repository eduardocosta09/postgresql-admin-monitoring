CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    data_cadastro DATE
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    categoria VARCHAR(50),
    preco NUMERIC(10,2)
);

CREATE TABLE vendas (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(id),
    data_venda TIMESTAMP,
    valor_total NUMERIC(10,2)
);

CREATE TABLE itens_venda (
    id SERIAL PRIMARY KEY,
    venda_id INT REFERENCES vendas(id),
    produto_id INT REFERENCES produtos(id),
    quantidade INT,
    preco_unitario NUMERIC(10,2)
);

CREATE TABLE usuarios_sistema (
    id SERIAL PRIMARY KEY,
    usuario VARCHAR(50),
    perfil VARCHAR(30)
);

CREATE TABLE logs_acesso (
    id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES usuarios_sistema(id),
    data_acesso TIMESTAMP,
    acao VARCHAR(100)
);
