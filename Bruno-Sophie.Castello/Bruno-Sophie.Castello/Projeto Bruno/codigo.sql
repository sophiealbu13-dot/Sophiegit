DROP DATABASE IF EXISTS projeto_assistencia_tecnica;
CREATE DATABASE projeto_assistencia_tecnica;
USE projeto_assistencia_tecnica;

-- DDL
CREATE TABLE clientes (
    id_clientes INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    cpf VARCHAR(60) NOT NULL,
    CONSTRAINT pk_clientes PRIMARY KEY (id_clientes),
    CONSTRAINT uq_clientes_email UNIQUE (email),
    CONSTRAINT uq_clientes_telefone UNIQUE (telefone),
    CONSTRAINT uq_clientes_cpf UNIQUE (cpf)
);

CREATE TABLE tecnicos (
    id_tecnicos INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    turno VARCHAR(20) NOT NULL,
    setor VARCHAR(60),
    especialidade VARCHAR(40) NOT NULL,
    status VARCHAR(15) NOT NULL DEFAULT 'ATIVO',
    CONSTRAINT pk_tecnicos PRIMARY KEY (id_tecnicos),
    CONSTRAINT chk_tecnicos_status CHECK (status IN ('ATIVO', 'INATIVO'))
);

CREATE TABLE pecas (
    id_pecas INT AUTO_INCREMENT,
    descricao_pecas VARCHAR(120) NOT NULL,
    fabricante VARCHAR(60),
    valor_peca DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    CONSTRAINT pk_pecas PRIMARY KEY (id_pecas),
    CONSTRAINT chk_pecas_estoque CHECK (quantidade_estoque >= 0)
);

CREATE TABLE equipamentos (
    id_equipamentos INT AUTO_INCREMENT,
    tipo VARCHAR(100) NOT NULL,
    numero_serie VARCHAR(60) NOT NULL,
    marca VARCHAR(60),
    modelo VARCHAR(60) NOT NULL,
    estado_entrada VARCHAR(60),
    id_clientes INT NOT NULL,
    CONSTRAINT pk_equipamentos PRIMARY KEY (id_equipamentos),
    CONSTRAINT uq_equipamentos_serie UNIQUE (numero_serie),
    CONSTRAINT fk_equipamentos_clientes FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes)
);

CREATE TABLE chamados (
    id_chamados INT AUTO_INCREMENT,
    data_atendimento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    defeito_relatado VARCHAR(120) NOT NULL,
    diagnostico VARCHAR(120),
    valor_servico DECIMAL(10,2) DEFAULT 0.00,
    status_chamados VARCHAR(20) NOT NULL DEFAULT 'ABERTO',
    id_equipamentos INT NOT NULL,
    id_tecnicos INT,
    CONSTRAINT pk_chamados PRIMARY KEY (id_chamados),
    CONSTRAINT chk_chamados_status CHECK (status_chamados IN ('ABERTO', 'EM_ATENDIMENTO', 'FINALIZADO')),
    CONSTRAINT fk_chamados_equipamentos FOREIGN KEY (id_equipamentos) REFERENCES equipamentos(id_equipamentos),
    CONSTRAINT fk_chamados_tecnicos FOREIGN KEY (id_tecnicos) REFERENCES tecnicos(id_tecnicos)
);

CREATE TABLE chamados_pecas (
    id_chamados INT NOT NULL,
    id_pecas INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    valor_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_chamados_pecas PRIMARY KEY (id_chamados, id_pecas),
    CONSTRAINT chk_chamados_pecas_qtd CHECK (quantidade > 0),
    CONSTRAINT fk_cp_chamados FOREIGN KEY (id_chamados) REFERENCES chamados(id_chamados),
    CONSTRAINT fk_cp_pecas FOREIGN KEY (id_pecas) REFERENCES pecas(id_pecas)
);

SHOW TABLES;

-- DML
INSERT INTO clientes (nome, email, telefone, cpf) VALUES
('Laura C', 'laura.c@gmail.com', '123456789', '632636284628462'),
('Leonardo', 'leonardo@gmail.com', '987654321', '2387397293'),
('Pablo', 'pablo@gmail.com', '555555555', '2636634468736426'),
('Elena', 'elena@gmail.com', '123242541', '8173274723749827'),
('Sophie', 'sophie@gmail.com', '1239493828', '12483927483578'),
('Nathaniel', 'nathaniel@gmail.com', '192883823', '253463453523'),
('Maria Luisa', 'marialuisa@gmail.com', '342522232', '4234423424523'),
('Alia', 'alia@gmail.com', '92398878', '254358934593840'),
('Tatianne', 'tatianne@gmail.com', '232745273', '24763762746782'),
('Mayara', 'mayara@gmail.com', '928723231', '432764782635862');

INSERT INTO tecnicos (nome, turno, setor, especialidade, status) VALUES
('Laura', 'Tarde', 'Atendimento ao Cliente', 'Recuperação de Dados', 'ATIVO'),
('Pablo', 'Manhã', 'Manutenção', 'Microsoldagem', 'ATIVO'),
('Sophie', 'Noite', 'Manutenção', 'Infraestrutura e Redes', 'ATIVO'),
('Livia', 'Tarde', 'Controle de Qualidade', 'Segurança de Dados', 'ATIVO'),
('Leonardo', 'Noite', 'Estoque e Compra', 'Assistência Técnica Autorizada', 'ATIVO'),
('Miguel', 'Noite', 'Triagem e Diagnóstico Inicial', 'Especialista por marca', 'ATIVO'),
('Larissa', 'Manhã', 'Acabamento e recondicionamento', 'Microsoldagem', 'ATIVO'),
('Merisa', 'Tarde', 'Estoque e Compra', 'Recuperação de Dados', 'ATIVO'),
('Piper', 'Manhã', 'Reparo Modular', 'Técnico em Campo', 'ATIVO');

INSERT INTO pecas (descricao_pecas, fabricante, valor_peca, quantidade_estoque) VALUES
('Placa', 'Micron', 1000.00, 3652),
('Parafuso', 'PINGOOD', 85.00, 5631),
('Bateria', 'BYD', 420.00, 2568),
('Compressor', 'Forward', 330.00, 413),
('Carcaça', 'ZAGG', 900.00, 1559),
('Sensores', 'Bosch Sensortec', 99.90, 5614);

INSERT INTO equipamentos (tipo, numero_serie, marca, modelo, estado_entrada, id_clientes) VALUES
('Placa Principal', '156', 'Micron', 'Modelo A', 'ABERTO', 1),
('Parafuso Phillips', '164', 'PINGOOD', 'Modelo B', 'ABERTO', 2),
('Baterias íon de lítio', '147', 'BYD', 'Modelo C', 'ABERTO', 3),
('Compressor Portátil', '129', 'Forward', 'Modelo D', 'ABERTO', 4),
('Carcaça Tampa traseira', '136', 'ZAGG', 'Modelo E', 'ABERTO', 5),
('Sensores Acelerômetro', '171', 'Bosch Sensortec', 'Modelo F', 'ABERTO', 6);

INSERT INTO chamados (data_atendimento, defeito_relatado, diagnostico, valor_servico, status_chamados, id_equipamentos, id_tecnicos) VALUES
('2026-09-24', 'Trava na tela inicial', NULL, 100.89, 'ABERTO', 1, 1),
('2026-07-16', 'Demora no carregamento e estufamento da bateria', NULL, 800.40, 'ABERTO', 2, 2),
('2026-08-17', 'Não liga', NULL, 900.00, 'ABERTO', 3, 3),
('2026-07-18', 'Dificuldade de Navegação na WEB', 'Vírus detectado e formatação agendada', 300.40, 'ABERTO', 4, 4),
('2026-08-18', 'Tela quebrada', NULL, 1020.45, 'ABERTO', 5, 5),
('2026-11-18', 'Superaquecimento', NULL, 250.60, 'ABERTO', 6, 6);

-- DQL
SELECT * FROM clientes;
SELECT nome, email FROM clientes;

SELECT nome, setor
FROM tecnicos
WHERE turno = 'Tarde';

SELECT nome, turno, setor
FROM tecnicos
WHERE setor = 'Manutenção'
AND (turno = 'Manhã' OR turno = 'Noite');

SELECT descricao_pecas, valor_peca
FROM pecas
WHERE valor_peca BETWEEN 0 AND 420;

SELECT descricao_pecas, fabricante
FROM pecas
WHERE fabricante NOT IN ('BYD', 'Forward');

SELECT tipo, numero_serie, marca, modelo, estado_entrada
FROM equipamentos
WHERE tipo LIKE '%Placa Principal%';

SELECT tipo, numero_serie
FROM equipamentos
ORDER BY numero_serie ASC;

SELECT COUNT(*) AS CHAMADAS
FROM chamados
WHERE status_chamados = 'ABERTO';

SELECT id_chamados, data_atendimento, valor_servico
FROM chamados
WHERE data_atendimento BETWEEN '2026-07-16' AND '2026-08-18';
