CREATE DATABASE brain;
USE brain;

CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(250) NOT NULL,
    nome VARCHAR(250) NOT NULL,
    senha VARCHAR(100) NOT NULL
);

CREATE TABLE sessao_estudos (
    id_sessao INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    tempo_total TIME NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);

CREATE TABLE quiz (
    id_quiz INT PRIMARY KEY AUTO_INCREMENT,
    id_sessao INT NOT NULL,
    perguntas VARCHAR(250) NOT NULL,
    respostas VARCHAR(250) NOT NULL,
    FOREIGN KEY (id_sessao) REFERENCES sessao_estudos (id_sessao)
);

CREATE TABLE vestibular (
    id_vestibular INT PRIMARY KEY AUTO_INCREMENT,
    id_sessao INT NOT NULL,
    nome VARCHAR(250) NOT NULL,
    ano YEAR NOT NULL,
    instituicao VARCHAR(250) NOT NULL,
    materia VARCHAR(250) NOT NULL,
    descricao VARCHAR(250) NOT NULL,
    questoes INT NOT NULL,
    respostas INT NOT NULL,
    FOREIGN KEY (id_sessao) REFERENCES sessao_estudos (id_sessao)
);

CREATE TABLE meditacao (
    id_meditacao INT PRIMARY KEY AUTO_INCREMENT,
    id_sessao INT NOT NULL,
    caminho_arquivo VARCHAR(255) NOT NULL,
    duracao TIME NOT NULL,
    descricao VARCHAR(250) NOT NULL,
    titulo VARCHAR(250) NOT NULL,
    FOREIGN KEY (id_sessao) REFERENCES sessao_estudos (id_sessao)
);

CREATE TABLE material_didatico (
    id_material INT PRIMARY KEY AUTO_INCREMENT,
    id_sessao INT NOT NULL,
    materia VARCHAR(250) NOT NULL,
    formato VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_sessao) REFERENCES sessao_estudos (id_sessao)
);

CREATE TABLE anotacoes (
    id_anotacoes INT PRIMARY KEY AUTO_INCREMENT,
    id_material INT,
    titulo VARCHAR(50),
    sumario VARCHAR(250),
    anotacoes VARCHAR(500),
    FOREIGN KEY (id_material) REFERENCES material_didatico (id_material)
);

-- Usuários
INSERT INTO usuario (email, nome, senha) VALUES
('maria@gmail.com', 'Maria Silva', '123456'),
('joao@gmail.com', 'João Souza', 'abcdef'),
('ana@gmail.com', 'Ana Costa', 'senha123');

-- Sessões de estudo (associadas a usuários)
INSERT INTO sessao_estudos (id_usuario, tempo_total, data_inicio, data_fim) VALUES
(1, '02:30:00', '2025-09-01', '2025-09-01'),
(2, '01:45:00', '2025-09-02', '2025-09-02'),
(3, '03:15:00', '2025-09-03', '2025-09-03');

-- Quiz (ligado à sessão de estudos)
INSERT INTO quiz (id_sessao, perguntas, respostas) VALUES
(1, 'Qual a capital da França?', 'Paris'),
(1, '2 + 2 = ?', '4'),
(2, 'Quem descobriu o Brasil?', 'Pedro Álvares Cabral');

-- Vestibular
INSERT INTO vestibular (id_sessao, nome, ano, instituicao, materia, descricao, questoes, respostas) VALUES
(1, 'ENEM', 2024, 'MEC', 'Matemática', 'Questões de geometria e álgebra', 180, 180),
(2, 'Fuvest', 2023, 'USP', 'História', 'Questões sobre Brasil Colônia', 90, 90);

-- Meditação
INSERT INTO meditacao (id_sessao, caminho_arquivo, duracao, descricao, titulo) VALUES
(1, 'med1.mp3', '00:10:00', 'Meditação guiada curta', 'Relaxamento Rápido'),
(2, 'med2.mp3', '00:20:00', 'Meditação guiada longa', 'Foco e Atenção');

-- Material Didático
INSERT INTO material_didatico (id_sessao, materia, formato) VALUES
(1, 'Matemática', 'PDF'),
(2, 'História', 'Vídeo'),
(3, 'Biologia', 'Ebook');

-- Anotações (ligadas ao material didático)
INSERT INTO anotacoes (id_material, titulo, sumario, anotacoes) VALUES
(1, 'Trigonometria', 'Resumo das fórmulas principais', 'Anotei as relações seno, cosseno e tangente'),
(2, 'Revolução Francesa', 'Principais eventos de 1789', 'Resumo sobre queda da Bastilha e Assembleia Nacional'),
(3, 'Genética', 'Leis de Mendel', 'Resumo sobre dominância e segregação');
