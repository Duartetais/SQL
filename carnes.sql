CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    setor VARCHAR(255) NOT NULL,
    refrigerado BOOLEAN
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    peso_kg DECIMAL(6,3),
    origem VARCHAR(100),
    valor DECIMAL(8,2),
    categoria_id BIGINT,
    CONSTRAINT fk_carnes_categorias FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (setor, refrigerado) VALUES 
('Bovinos', true),
('Aves', true),
('Suínos', true),
('Embutidos', true),
('Acompanhamentos', false);

INSERT INTO tb_produtos (nome, peso_kg, origem, valor, categoria_id) VALUES 
('Picanha', 1.200, 'Brasil', 95.00, 1),
('Asinha de Frango', 2.000, 'Brasil', 35.00, 2),
('Costela Suína', 1.500, 'Brasil', 58.00, 3),
('Linguiça Toscana', 1.000, 'Brasil', 28.00, 4),
('Carvão 5kg', 5.000, 'Brasil', 25.00, 5),
('Filé Mignon', 1.000, 'Paraguai', 120.00, 1),
('Coração de Frango', 0.500, 'Brasil', 22.00, 2),
('Panceta', 0.800, 'Brasil', 45.00, 3);

SELECT * FROM tb_produtos WHERE valor > 50.00;
SELECT * FROM tb_produtos WHERE valor BETWEEN 50.00 AND 150.00;
SELECT * FROM tb_produtos WHERE nome LIKE '%g%';

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.setor = 'Aves';