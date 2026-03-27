CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    area VARCHAR(255) NOT NULL,
    certificacao_inclusa BOOLEAN
);

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    carga_horaria INT,
    instrutor VARCHAR(255),
    valor DECIMAL(8,2),
    categoria_id BIGINT,
    CONSTRAINT fk_cursos_categorias FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (area, certificacao_inclusa) VALUES 
('Java', true),
('Python', true),
('Marketing Digital', false),
('Design UX/UI', true),
('Soft Skills', false);

INSERT INTO tb_cursos (nome, carga_horaria, instrutor, valor, categoria_id) VALUES 
('Java Full Stack', 400, 'Gabi Lopes', 800.00, 1),
('Python para Dados', 120, 'Marcos Silva', 650.00, 2),
('Gestão de Tráfego', 60, 'Ana Paula', 450.00, 3),
('Figma do Zero', 80, 'Bruno Lima', 550.00, 4),
('Comunicação Assertiva', 20, 'Carla Dias', 150.00, 5),
('Spring Boot Expert', 100, 'Gabi Lopes', 900.00, 1),
('Django Framework', 90, 'Marcos Silva', 720.00, 2),
('Adobe XD Avançado', 40, 'Bruno Lima', 300.00, 4);

SELECT * FROM tb_cursos WHERE valor > 500.00;
SELECT * FROM tb_cursos WHERE valor BETWEEN 600.00 AND 1000.00;
SELECT * FROM tb_cursos WHERE nome LIKE '%c%';

SELECT * FROM tb_cursos 
INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id;

SELECT * FROM tb_cursos 
INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id
WHERE tb_categorias.area = 'Java';