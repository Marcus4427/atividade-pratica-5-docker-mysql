-- Nome: Marcus Williann Neres Dos Santos
-- Matrícula: 2224290017
-- Atividade prática 5 - Script de criação do banco MySQL

CREATE DATABASE IF NOT EXISTS bd_produtos;

USE bd_produtos;

CREATE TABLE IF NOT EXISTS produtos (
    cod_produto INT(11) AUTO_INCREMENT,
    nome_produto VARCHAR(255),
    preco_produto DECIMAL(10,2),
    PRIMARY KEY (cod_produto)
);

INSERT INTO produtos (nome_produto, preco_produto)
VALUES 
('Iphone 15', 14500.00),
('Playstation 5', 6000.00),
('Samsung Galaxy 18', 9500.00),
('Notebook Dell Inspiron', 4200.00),
('Mouse Gamer Logitech', 250.00),
('Monitor LG Ultrawide', 1300.00);