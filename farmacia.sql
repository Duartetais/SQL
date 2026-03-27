CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255) NOT NULL,
    receita_obrigatoria BOOLEAN
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    marca VARCHAR(255),
    quantidade_estoque INT,
    valor DECIMAL(8,2),
    categoria_id BIGINT,
    CONSTRAINT fk_produtos_categorias FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, receita_obrigatoria) VALUES 
('Medicamento Genérico', false),
('Medicamento Controlado', true),
('Cosméticos', false),
('Higiene Pessoal', false),
('Suplementos', false);

INSERT INTO tb_produtos (nome, marca, quantidade_estoque, valor, categoria_id) VALUES 
('Dipirona', 'Medley', 100, 12.00, 1),
('Amoxicilina', 'EMS', 50, 65.00, 2),
('Creme Facial', 'Loreal', 20, 89.90, 3),
('Shampoo Anticaspa', 'Clear', 40, 25.50, 4),
('Vitamina C', 'Sundown', 30, 55.00, 5),
('Protetor Solar', 'La Roche', 15, 110.00, 3),
('Sabonete Líquido', 'Dove', 60, 18.00, 4),
('Dorflex', 'Sanofi', 200, 4.50, 1);

SELECT * FROM tb_produtos WHERE valor > 50.00;
SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;
SELECT * FROM tb_produtos WHERE nome LIKE '%me%';

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos 
INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.tipo = 'Cosméticos';