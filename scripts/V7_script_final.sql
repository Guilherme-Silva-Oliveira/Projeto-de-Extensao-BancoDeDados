DROP DATABASE IF EXISTS sax_bd;

CREATE DATABASE IF NOT EXISTS sax_bd
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE sax_bd;
SELECT *
FROM mysql.user;
-- class app

SET NAMES utf8mb4;

CREATE TABLE professor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    email VARCHAR(45) NOT NULL,
    telefone VARCHAR(45) NOT NULL
);

CREATE TABLE motivo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL
);

-- fornecedor

CREATE TABLE tipo_fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_tipo VARCHAR(45) NOT NULL
);

CREATE TABLE fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_fornecedor_id INT NOT NULL,
    nome VARCHAR(45) NOT NULL,
    email VARCHAR(45) NOT NULL,
    telefone VARCHAR(45) NOT NULL,
    CONSTRAINT fk_fornecedor_tipo FOREIGN KEY (tipo_fornecedor_id) REFERENCES tipo_fornecedor(id)
);

-- almoxarifado e limites

CREATE TABLE almoxarifado (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_sala INT NOT NULL
);

CREATE TABLE almoxarife (
    id INT AUTO_INCREMENT PRIMARY KEY,
    almoxarifado_id INT NOT NULL,
    nome VARCHAR(45) NOT NULL,
    role VARCHAR(45),
    email VARCHAR(45) NOT NULL,
    telefone VARCHAR(45) NOT NULL,
    data_criacao DATE,
    ultimo_acesso DATETIME,
    status_usuario TINYINT(1),
    senha VARCHAR(255) NOT NULL,
    CONSTRAINT fk_almoxarife_almoxarifado FOREIGN KEY (almoxarifado_id) REFERENCES almoxarifado(id)
);

-- material (unidade de medida e categoria)

CREATE TABLE categoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(45) NOT NULL
);

CREATE TABLE unidade_medida (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_unidade VARCHAR(45) NOT NULL
);

CREATE TABLE setor_estoque (
	id INT AUTO_INCREMENT PRIMARY KEY,
    almoxarifado_id INT,
    identificador_setor VARCHAR(255) NOT NULL,
    CONSTRAINT fk_almoxarifado_setor FOREIGN KEY (almoxarifado_id) REFERENCES almoxarifado(id)
);

CREATE TABLE material (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id INT NOT NULL,
    almoxarifado_id INT NOT NULL,
    setor_id INT NOT NULL,
    nome_material VARCHAR(45) NOT NULL,
    unidade_medida_id INT NOT NULL,
    quantidade INT NOT NULL,
    descricao VARCHAR(200),
    deve_devolver TINYINT(1),
    data_vencimento DATE,
    CONSTRAINT fk_material_setor FOREIGN KEY (setor_id) REFERENCES setor_estoque(id),
    CONSTRAINT fk_material_categoria FOREIGN KEY (categoria_id) REFERENCES categoria(id),
    CONSTRAINT fk_material_almoxarifado FOREIGN KEY (almoxarifado_id) REFERENCES almoxarifado(id),
    CONSTRAINT fk_material_unidade FOREIGN KEY (unidade_medida_id) REFERENCES unidade_medida(id)
);

CREATE TABLE limite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    desc_limite VARCHAR(45) NOT NULL,
    limite DECIMAL(10,2),
    material_id INT NOT NULL,
    CONSTRAINT fk_limite_material FOREIGN KEY (material_id) REFERENCES material(id)
);

CREATE TABLE pedido_entrada (
	id INT PRIMARY KEY AUTO_INCREMENT,
	professor_id INT,
    fornecedor_id INT,
    material_id INT NOT NULL,
    quantidade INT NOT NULL,
    data_entrada DATETIME NOT NULL,
    is_devolucao BOOLEAN DEFAULT 0,
    CONSTRAINT fk_pedido_entrada_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES fornecedor(id),
    CONSTRAINT fk_pedido_entrada_material FOREIGN KEY (material_id) REFERENCES material(id)
);

CREATE TABLE inteligencia_artificial (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_modelo VARCHAR(45) NOT NULL,
    tokens_utilizados BIGINT,
    ultima_utilizacao DATETIME
);

CREATE TABLE solicitacao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    professor_id INT NOT NULL,
    motivo_id INT NOT NULL,
    materiais VARCHAR(255) NOT NULL,
    inteligencia_artificial_id INT,
    descricao VARCHAR(45) NOT NULL,
    data_solicitacao DATETIME NOT NULL,
    data_para_envio DATETIME NOT NULL,
    alerta VARCHAR(255),
    CONSTRAINT fk_solicitacao_professor FOREIGN KEY (professor_id) REFERENCES professor(id),
    CONSTRAINT fk_solicitacao_motivo FOREIGN KEY (motivo_id) REFERENCES motivo(id)
);

CREATE TABLE lista_material (
	id INT AUTO_INCREMENT PRIMARY KEY,
    solicitacao_id INT,
    material_id INT,
    reservado TINYINT(1),
    deve_devolver TINYINT(1),
    quantidade INT,
    CONSTRAINT fk_material_lista FOREIGN KEY (material_id) REFERENCES material(id),
    CONSTRAINT fk_solicitacao_lista FOREIGN KEY (solicitacao_id) REFERENCES solicitacao(id)
);

CREATE TABLE historico (
	id INT AUTO_INCREMENT PRIMARY KEY,
    solicitacao_id INT NOT NULL,
    data_alteracao DATETIME NOT NULL,
    motivo_reprovacao VARCHAR(500),
    status_solicitacao VARCHAR(45) NOT NULL,
    CONSTRAINT fk_solicitacao_historico FOREIGN KEY (solicitacao_id) REFERENCES solicitacao(id)
);

CREATE TABLE alerta_devolucao (
	id INT AUTO_INCREMENT PRIMARY KEY,
    solicitacao_id INT,
    professor_id INT,
    descricao VARCHAR(255) NOT NULL,
    devolvido TINYINT(1) NOT NULL,
    CONSTRAINT fk_solicitacao_devolucao FOREIGN KEY (solicitacao_id) REFERENCES solicitacao(id),
    CONSTRAINT fk_professor_devolucao FOREIGN KEY (professor_id) REFERENCES professor(id)
);

CREATE TABLE status_historico (
	id INT AUTO_INCREMENT PRIMARY KEY,
    desc_status VARCHAR(45) NOT NULL
);

CREATE TABLE alerta_solicitacao (
	id INT AUTO_INCREMENT PRIMARY KEY,
    solicitacao_id INT,
    descricao VARCHAR(255) NOT NULL,
    resolvido TINYINT(1) NOT NULL,
    CONSTRAINT fk_solicitacao_alerta FOREIGN KEY (solicitacao_id) REFERENCES solicitacao(id)
);

CREATE TABLE alerta_verificacao (
	id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(255) NOT NULL,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    data_criacao DATETIME,
    solicitacao_id INT,
	CONSTRAINT fk_verificacao_solicitacao FOREIGN KEY (solicitacao_id) REFERENCES solicitacao(id)
);
SELECT * FROM alerta_verificacao;

-- CADASTROS
INSERT INTO almoxarifado (numero_sala) VALUES (123);

INSERT INTO almoxarife (almoxarifado_id, nome, role , email, telefone, data_criacao, ultimo_acesso, status_usuario, senha) VALUES
(1, 'Guilherme Silva','ADMIN', 'guilherme@gmail.com', '11988888888', '2026-05-21 18:20:42' , '2026-05-26 18:20:42' , 1 ,'$2a$10$3uzNYzkwgxBp9Pt9bPjAMu3PLJNPTlcMMm5vG9rLUTAzxWpOBIkDK');

INSERT INTO inteligencia_artificial (nome_modelo, tokens_utilizados, ultima_utilizacao) VALUES
('llama-3.3-70b-versatile', 3200100, '2026-05-26 18:20:42');

INSERT INTO status_historico (desc_status) VALUES ("RECEBIDA"), ("ACEITA"),("REJEITADA"),("PENDENTE_ENTREGA"),("PRAZO_EXPIRADO"),("CANCELADA"),("FINALIZADA"),("PENDENTE_DEVOLUÇÃO");

INSERT INTO setor_estoque (almoxarifado_id, identificador_setor) VALUES
(1,'Entrada'),(1,'Itens Pequenos'),(1,'Festas'),(1,'Tecidos'),(1,'Cartazes e Barbantes'),(1,'Cestas e Fitas'),(1,'Outros'),(1,'Papéis e Cartolinas'),(1,'Tintas'),(1,'Papéis');



-- SELECTS DE TODAS AS TABELAS (Testadas)
SELECT * FROM almoxarifado;
SELECT * FROM almoxarife;
SELECT * FROM categoria;
SELECT * FROM tipo_fornecedor;
SELECT * FROM fornecedor;
SELECT * FROM unidade_medida;
SELECT * FROM material;
SELECT * FROM pedido_entrada;
SELECT * FROM professor;
SELECT * FROM motivo;
SELECT * FROM limite;
SELECT * FROM inteligencia_artificial;
SELECT * FROM solicitacao;
SELECT * FROM lista_material;
SELECT * FROM historico;
SELECT * FROM status_historico;
SELECT * FROM alerta_devolucao;
SELECT * FROM alerta_solicitacao;
SELECT * FROM alerta_verificacao;


USE sax_bd;

-- =====================================================
-- 1. PROFESSORES
-- =====================================================

INSERT INTO professor (nome, email, telefone) VALUES
('Ana Carolina Souza', 'ana.souza@escola.com', '11987651001'),
('Bruno Henrique Lima', 'bruno.lima@escola.com', '11987651002'),
('Camila Ferreira Alves', 'camila.alves@escola.com', '11987651003'),
('Diego Martins Costa', 'diego.costa@escola.com', '11987651004'),
('Eduarda Oliveira Santos', 'eduarda.santos@escola.com', '11987651005'),
('Felipe Rodrigues Melo', 'felipe.melo@escola.com', '11987651006'),
('Mariana Ribeiro Lopes', 'mariana.lopes@escola.com', '11987651007'),
('Rafael Gomes Pereira', 'rafael.pereira@escola.com', '11987651008');

-- =====================================================
-- 2. MOTIVOS DAS SOLICITAÇÕES
-- =====================================================

INSERT INTO motivo (descricao) VALUES
('Aula prática'),
('Reposição de materiais'),
('Projeto interdisciplinar'),
('Atividade avaliativa'),
('Evento escolar'),
('Manutenção'),
('Experimento de laboratório'),
('Uso administrativo');

-- =====================================================
-- 3. TIPOS DE FORNECEDOR
-- =====================================================

INSERT INTO tipo_fornecedor (nome_tipo) VALUES
('Papelaria'),
('Informática'),
('Laboratório'),
('Material de limpeza'),
('Distribuidora geral');

-- =====================================================
-- 4. FORNECEDORES
-- =====================================================

INSERT INTO fornecedor
(tipo_fornecedor_id, nome, email, telefone) VALUES
(1, 'Papelaria Central', 'vendas@papelariacentral.com', '1130011001'),
(1, 'Mundo do Papel', 'contato@mundodopapel.com', '1130011002'),
(2, 'Tech Escolar', 'vendas@techescolar.com', '1130011003'),
(3, 'Lab Solutions', 'contato@labsolutions.com', '1130011004'),
(4, 'Limpeza Total', 'vendas@limpezatotal.com', '1130011005'),
(5, 'Distribuidora Paulista', 'pedidos@distribuidorapaulista.com', '1130011006');

-- =====================================================
-- CATEGORIAS
-- =====================================================

INSERT INTO categoria (nome_categoria)
SELECT 'Papelaria'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Papelaria'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Informática'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Informática'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Laboratório'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Laboratório'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Limpeza'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Limpeza'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Escritório'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Escritório'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Artes'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Artes'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Segurança'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Segurança'
);

INSERT INTO categoria (nome_categoria)
SELECT 'Consumo geral'
WHERE NOT EXISTS (
    SELECT 1 FROM categoria WHERE nome_categoria = 'Consumo geral'
);

-- =====================================================
-- 6. UNIDADES DE MEDIDA
-- =====================================================

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Unidade'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Unidade'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Pacote'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Pacote'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Caixa'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Caixa'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Resma'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Resma'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Litro'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Litro'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Quilograma'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Quilograma'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Metro'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Metro'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Par'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Par'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Folha'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Folha'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Bloco'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Bloco'
);

INSERT INTO unidade_medida (nome_unidade)
SELECT 'Rolo'
WHERE NOT EXISTS (
    SELECT 1 FROM unidade_medida WHERE nome_unidade = 'Rolo'
);

-- =====================================================
-- 7. MATERIAIS
-- Pressupõe almoxarifado ID 1 e setores ID 1, 2 e 3
-- =====================================================

USE sax_bd;

-- =====================================================
-- MATERIAIS
-- =====================================================

INSERT INTO material
(
    categoria_id,
    almoxarifado_id,
    setor_id,
    nome_material,
    unidade_medida_id,
    quantidade,
    descricao,
    deve_devolver,
    data_vencimento
)
VALUES

-- PAPELARIA | PAPÉIS E CARTOLINAS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha Canson A4',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    0, 'Estoque informado: 0 folhas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha Canson A3',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    110, '110 blocos com 20 folhas cada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha Kraft A4',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    4, '4 blocos com 20 folhas cada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha Quadriculado A4',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    40, '40 blocos com 50 folhas cada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha sem pauta',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    10, '10 blocos com 20 folhas cada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha com pauta',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    3, '3 blocos com 20 folhas cada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel laminado',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    220, '220 folhas; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Contact',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    220, '220 unidades; apresentação não especificada', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Seda',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    130, '130 folhas; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Carmuça',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    230, '230 unidades; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Colorido A4',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Bloco' LIMIT 1),
    20, '20 blocos; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Crepom',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    13, '13 folhas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Scrap Boom A4',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    120, '120 folhas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Color Set',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    550, '550 folhas; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Cartão',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    450, '450 folhas; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel Cartolina',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    200, '200 folhas; cores variadas', 0, NULL
),

-- ARTES | TINTAS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Tintas' AND almoxarifado_id = 1 LIMIT 1),
    'Tinta Guache',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    350, '350 unidades; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Tintas' AND almoxarifado_id = 1 LIMIT 1),
    'Tinta PVA',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    380, '380 unidades; cores variadas', 0, NULL
),

-- ARTES | ITENS PEQUENOS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Penas artificiais',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    1, '1 caixa', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Pincel tamanho 24',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    150, '150 pincéis tamanho 24', 0, NULL
),

-- FESTAS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Guarda-sol',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    2, '2 unidades', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Cadeira de praia',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    4, '4 unidades', 0, NULL
),

-- ITENS PEQUENOS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Bastão de cola quente fino',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    200, '200 unidades', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Bastão de cola quente grosso',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    800, '800 unidades', 0, NULL
),

-- PAPÉIS E CARTOLINAS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel alumínio',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    20, '20 unidades/rolos; apresentação conforme cadastro', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Papel filme',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    21, '21 unidades/rolos; apresentação conforme cadastro', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Papéis e Cartolinas' AND almoxarifado_id = 1 LIMIT 1),
    'Folha celofane',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    300, '300 folhas', 0, NULL
),

-- FITAS E BARBANTES

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita crepe larga',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    70, '70 unidades/rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita crepe fina',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    250, '250 unidades/rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita Durex larga',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    120, '120 unidades/rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita Durex fina',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    55, '55 unidades/rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita Dupla Face',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    0, 'Estoque informado: 0', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita Metaloide',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    120, '120 unidades/rolos; cores variadas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Papelaria' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cestas e Fitas' AND almoxarifado_id = 1 LIMIT 1),
    'Fita Durex Colorida',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    35, '35 unidades/rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cartazes e Barbantes' AND almoxarifado_id = 1 LIMIT 1),
    'Barbante',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Rolo' LIMIT 1),
    20, '20 rolos', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Cartazes e Barbantes' AND almoxarifado_id = 1 LIMIT 1),
    'Fio de nylon',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    15, '15 unidades; apresentação não especificada', 0, NULL
),

-- ARTES | ITENS PEQUENOS

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Eva',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Folha' LIMIT 1),
    250, '250 folhas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Palito de Churrasco',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Pacote' LIMIT 1),
    2, '2 pacotes', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Artes' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Itens Pequenos' AND almoxarifado_id = 1 LIMIT 1),
    'Palito de sorvete',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Pacote' LIMIT 1),
    2, '2 pacotes', 0, NULL
),

-- FESTAS | CAIXAS E ACERVO

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de tecido',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    3, '3 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de Fantasias',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    3, '3 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de TNT',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    1, '1 caixa', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa Feltro',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    1, '1 caixa', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de Juta',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    3, '3 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de Lã',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    2, '2 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de Linha',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    1, '1 caixa', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de Folhas e Gramas',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    4, '4 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Acervo de festa Junina',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    6, '6 caixas', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Caixa de cortina',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Caixa' LIMIT 1),
    1, '1 caixa', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Cabides',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    100, '100 unidades', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Acessório formatura infantil II',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    1, '1 unidade', 0, NULL
),

(
    (SELECT id FROM categoria WHERE nome_categoria = 'Consumo geral' LIMIT 1),
    1,
    (SELECT id FROM setor_estoque WHERE identificador_setor = 'Festas' AND almoxarifado_id = 1 LIMIT 1),
    'Cestos',
    (SELECT id FROM unidade_medida WHERE nome_unidade = 'Unidade' LIMIT 1),
    13, '13 unidades', 0, NULL
);

-- =====================================================
-- 8. LIMITES DE ESTOQUE
-- =====================================================

INSERT INTO limite (desc_limite, limite, material_id) VALUES
('Estoque minimo', 30, 1),
('Estoque minimo', 50, 2),
('Estoque minimo', 40, 3),
('Estoque minimo', 20, 4),
('Estoque minimo', 10, 5),
('Estoque minimo', 15, 6),
('Estoque minimo', 10, 7),
('Estoque minimo', 8, 8),
('Estoque minimo', 15, 9),
('Estoque minimo', 10, 10),
('Estoque minimo', 20, 11),
('Estoque minimo', 10, 12),
('Estoque minimo', 10, 13),
('Estoque minimo', 5, 14),
('Estoque minimo', 10, 15),
('Estoque minimo', 10, 16),
('Estoque minimo', 5, 17),
('Estoque minimo', 15, 18);

select * from alerta_solicitacao;
select * from alerta_devolucao;
select * from alerta_verificacao;
