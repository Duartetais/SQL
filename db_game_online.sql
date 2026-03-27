DROP DATABASE IF EXISTS db_generation_game_online;
-- 1. Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS db_generation_game_online;
USE db_generation_game_online;

-- 2. Criação da tabela tb_classes
CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(255) NOT NULL,
    tipo_combate VARCHAR(100), -- Ex: Distância, Corpo a Corpo, Mágico
    descricao VARCHAR(255)
);

-- 3. Criação da tabela tb_personagens
CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    nivel INT,
    poder_ataque INT,
    poder_defesa INT,
    classe_id BIGINT,
    -- 4. Criando a Foreign Key
    CONSTRAINT fk_personagens_classes FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

-- 5. Inserção de 5 registros na tb_classes
INSERT INTO tb_classes (nome_classe, tipo_combate, descricao) VALUES 
('Guerreiro', 'Corpo a corpo', 'Especialista em combate físico'),
('Mago', 'Mágico', 'Mestre das artes arcanas e feitiços'),
('Arqueiro', 'Distância', 'Atirador de elite com precisão'),
('Ladino', 'Furtivo', 'Especialista em agilidade e venenos'),
('Paladino', 'Híbrido', 'Defensor sagrado com alta resistência');

-- 6. Inserção de 8 registros na tb_personagens
INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, classe_id) VALUES 
('Cedric', 50, 3500, 2000, 1),
('Harry', 80, 5000, 1500, 2),
('Hermione', 45, 2800, 1200, 2),
('Ron', 15, 500, 800, 4),
('Draco', 48, 3000, 3200, 1),
('Severus', 30, 2100, 1100, 2),
('Luna Lovegood', 25, 1800, 900, 3),
('Hagrid', 40, 2500, 2800, 5);

-- 7. SELECT: Poder de ataque maior que 2000
SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

-- 8. SELECT: Poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

-- 9. SELECT LIKE: Personagens com a letra 'C' no nome
SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

-- 10. SELECT INNER JOIN: Unindo as tabelas
SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

-- 11. SELECT INNER JOIN: Filtrando por classe específica (Mago)
SELECT tb_personagens.nome, tb_personagens.poder_ataque, tb_classes.nome_classe 
FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome_classe = 'Mago';
