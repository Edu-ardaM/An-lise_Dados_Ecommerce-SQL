CREATE TABLE cliente (
	id_cliente SERIAL PRIMARY KEY,
	nome VARCHAR (100) NOT NULL,
	email VARCHAR (100) UNIQUE NOT NULL, 
	cidade VARCHAR (80) NOT NULL,
	data_cadastro DATE NOT NULL
);

CREATE TABLE produtos (
	id_produto SERIAL PRIMARY KEY, 
	nome VARCHAR (100) NOT NULL,
	categoria VARCHAR (80) NOT NULL, 
	preco NUMERIC (10,2) NOT NULL,
	estoque INT NOT NULL
);

CREATE TABLE pedidos (
	id_pedido SERIAL PRIMARY KEY,
	id_cleinte INT NOT NULL REFERENCES clientes (id_cliente),
	data_pedido DATE NOT NULL DEFAULT CURRENT_DATE,
	status VARCHAR (30) NOT NULL
);

CREATE TABLE itens_pedido (
	id_item SERIAL PRIMARY KEY,
	id_pedido INT NOT NULL REFERENCES pedidos(id_pedido),
	id_produto INT NOT NULL REFERENCES produtos (id_produto),
	quantidade INT NOT NULL, 
	preco_unitario NUMERIC (10,2) NOT NULL
);

CREATE TABLE pagamentos (
	id_pagamento SERIAL PRIMARY KEY,
	id_pedido INT NOT NULL REFERENCES pedidos(id_pedido),
	metodo VARCHAR(50) NOT NULL, 
	valor_pago NUMERIC(10,2) NOT NULL
);


-- Inserindo dados da tabela clientes 
INSERT INTO clientes  (nome, email, cidade, data_cadastro) VALUES
('Ana Silva', 'ana.silva@gmail.com', 'São Paulo', '2024-01-05'),
('Bruno Oliveira', 'bruno.o@outlook.com', 'Rio de Janeiro', '2024-01-07'),
('Carla Souza', 'carla.souza@yahoo.com', 'Belo Horizonte', '2024-01-10'),
('Diego Santos', 'diego.santos@gmail.com', 'Curitiba', '2024-01-12'),
('Elena Pires', 'elena.pires@outlook.com', 'Porto Alegre', '2024-01-15'),
('Fabio Melo', 'fabio.melo@gmail.com', 'Fortaleza', '2024-01-18'),
('Gisele Lima', 'gisele.l@yahoo.com', 'Salvador', '2024-01-20'),
('Hugo Vaz', 'hugo.vaz@gmail.com', 'Brasília', '2024-01-22'),
('Isabela Rios', 'isabela.rios@outlook.com', 'Recife', '2024-01-25'),
('João Gomes', 'joao.gomes@gmail.com', 'Manaus', '2024-01-28'),
('Karen Neves', 'karen.n@yahoo.com', 'Belém', '2024-02-01'),
('Lucas Rocha', 'lucas.rocha@gmail.com', 'Goiânia', '2024-02-03'),
('Marina Dias', 'marina.dias@outlook.com', 'São Luís', '2024-02-05'),
('Natan Costa', 'natan.c@gmail.com', 'Natal', '2024-02-08'),
('Olivia Farias', 'olivia.f@yahoo.com', 'Maceió', '2024-02-10'),
('Paulo André', 'paulo.a@gmail.com', 'Teresina', '2024-02-12'),
('Quiteria Lins', 'quiteria@outlook.com', 'João Pessoa', '2024-02-15'),
('Rafael Mota', 'rafa.mota@gmail.com', 'Aracaju', '2024-02-18'),
('Sara Leite', 'sara.leite@yahoo.com', 'Cuiabá', '2024-02-20'),
('Tiago Abravanel', 'tiago.a@gmail.com', 'Campo Grande', '2024-02-22');
SELECT * FROM clientes;

-- Inserindo dados na tabela produtos
INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Notebook Lenovo', 'Informática', 3200.00, 8),
('Mouse Sem Fio', 'Informática', 80.00, 25),
('Teclado Mecânico', 'Informática', 250.00, 12),
('Monitor 24 Polegadas', 'Informática', 750.00, 9),
('Cadeira Gamer', 'Móveis', 900.00, 5),
('Smartphone Samsung S23', 'Celulares', 4200.00, 10),
('Carregador USB-C', 'Acessórios', 50.00, 50),
('Fone de Ouvido Bluetooth', 'Áudio', 150.00, 30),
('Webcam Full HD', 'Informática', 300.00, 15),
('Mesa de Escritório', 'Móveis', 450.00, 7),
('Roteador Wi-Fi 6', 'Redes', 600.00, 11),
('HD Externo 1TB', 'Hardware', 350.00, 20),
('SSD NVMe 500GB', 'Hardware', 280.00, 45),
('Placa de Vídeo RTX', 'Hardware', 2500.00, 3),
('Microfone Condensador', 'Áudio', 400.00, 6),
('Caixa de Som PC', 'Áudio', 120.00, 18),
('Impressora Jato de Tinta', 'Informática', 800.00, 4),
('Cabo HDMI 2.0', 'Acessórios', 40.00, 100),
('Estabilizador de Energia', 'Eletro', 200.00, 10),
('Hub USB 3.0', 'Acessórios', 90.00, 22);
SELECT * FROM produtos;

-- Inserindo dados na tabela pedidos
INSERT INTO pedidos (id_cliente, data_pedido, status) VALUES
(1, '2024-01-10', 'Concluído'),
(2, '2024-01-15', 'Concluído'),
(3, '2024-01-20', 'Cancelado'),
(4, '2024-02-05', 'Concluído'),
(5, '2024-02-10', 'Concluído'),
(1, '2024-02-15', 'Concluído'), -- Cliente 1 comprando de novo
(6, '2024-02-20', 'Concluído'),
(7, '2024-03-01', 'Pendente'),
(8, '2024-03-05', 'Concluído'),
(9, '2024-03-10', 'Concluído'),
(10, '2024-03-15', 'Concluído'),
(5, '2024-03-20', 'Concluído'), -- Cliente 5 comprando de novo
(11, '2024-04-02', 'Concluído'),
(12, '2024-04-05', 'Cancelado'),
(13, '2024-04-10', 'Concluído'),
(14, '2024-04-15', 'Concluído'),
(10, '2024-04-20', 'Concluído'), -- Cliente 10 comprando de novo
(15, '2024-05-01', 'Pendente'),
(16, '2024-05-05', 'Concluído'),
(1, '2024-05-10', 'Concluído'); -- Cliente 1 fidelizado
SELECT * FROM pedidos

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
-- Itens do Pedido 1
(1, 1, 1, 3200.00),
(1, 2, 2, 80.00),
-- Itens do Pedido 2
(2, 3, 1, 250.00),
-- Itens do Pedido 3 (Cancelado, mas os itens ficam registrados)
(3, 4, 1, 750.00),
-- Itens do Pedido 4
(4, 5, 1, 900.00),
-- Itens do Pedido 5
(5, 7, 2, 50.00),
-- Itens do Pedido 6 (Cliente 1 comprando de novo)
(6, 8, 1, 150.00),
(6, 18, 3, 40.00),
-- Itens do Pedido 7
(7, 9, 1, 300.00),
-- Itens do Pedido 8
(8, 13, 1, 280.00),
-- Itens do Pedido 9
(9, 20, 2, 90.00),
-- Itens do Pedido 10
(10, 6, 1, 4200.00),
(10, 7, 1, 50.00),
-- Itens do Pedido 11
(11, 12, 1, 350.00),
-- Itens do Pedido 12 (Cancelado)
(12, 14, 1, 2500.00),
-- Itens do Pedido 13
(13, 15, 1, 400.00),
-- Itens do Pedido 14
(14, 16, 2, 120.00),
-- Itens do Pedido 15
(15, 19, 1, 200.00),
-- Itens do Pedido 16
(16, 11, 1, 600.00),
-- Itens do Pedido 17
(17, 10, 1, 450.00),
-- Itens do Pedido 18
(18, 17, 1, 800.00),
-- Itens do Pedido 19
(19, 2, 1, 80.00),
-- Itens do Pedido 20
(20, 3, 1, 250.00);
SELECT * FROM itens_pedido ip 

INSERT INTO pagamentos (id_pedido, metodo, valor_pago) VALUES
(1, 'Cartão de Crédito', 3360.00),
(2, 'Pix', 250.00),
(4, 'Boleto', 900.00),
(5, 'Pix', 100.00),
(6, 'Cartão de Crédito', 270.00),
(8, 'Pix', 280.00),
(9, 'Boleto', 180.00),
(10, 'Cartão de Crédito', 4250.00),
(11, 'Pix', 350.00),
(13, 'Cartão de Crédito', 400.00),
(14, 'Boleto', 240.00),
(16, 'Pix', 600.00),
(17, 'Cartão de Crédito', 450.00),
(18, 'Pix', 800.00),
(19, 'Boleto', 80.00),
(20, 'Pix', 250.00);
SELECT * FROM pagamentos p 
