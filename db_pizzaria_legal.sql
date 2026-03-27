CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL,
    tamanho VARCHAR(50) 
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    ingredientes VARCHAR(500),
    borda_recheada BOOLEAN,
    valor DECIMAL(8,2),
    categoria_id BIGINT,
    CONSTRAINT fk_pizzas_categorias FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (descricao, tamanho) VALUES 
('Salgada Tradicional', 'Grande'),
('Salgada Especial', 'Grande'),
('Doce', 'Média'),
('Vegetariana', 'Grande'),
('Premium', 'Família');

INSERT INTO tb_pizzas (nome, ingredientes, borda_recheada, valor, categoria_id) VALUES 
('Mussarela', 'Molho, mussarela e orégano', false, 42.00, 1),
('Calabresa', 'Molho, calabresa e cebola', false, 46.00, 1),
('Frango com Catupiry', 'Frango desfiado e catupiry', true, 55.00, 2),
('Brigadeiro', 'Chocolate e granulado', false, 48.00, 3),
('Margherita', 'Mussarela, manjericão e tomate', false, 44.00, 4),
('Moda do Chef', 'Ingredientes selecionados', true, 85.00, 5),
('Portuguesa', 'Presunto, ovos e ervilha', true, 52.00, 1),
('Banana com Canela', 'Banana, leite condensado e canela', false, 45.00, 3);

SELECT * FROM tb_pizzas WHERE valor > 45.00;
SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;
SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';

SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.descricao = 'Doce';