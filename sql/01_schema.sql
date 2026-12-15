
-- ============================================================
-- REFEITORIO IFS - CAMPUS TOBIAS BARRETO
-- Banco de Dados: refeitorio_ifs
-- SGBD: MySQL / MariaDB
-- Etapa 3: DDL (CREATE, ALTER e DROP)
-- ============================================================


-- ============================================================
-- 1. CRIACAO DO BANCO DE DADOS
-- ============================================================

DROP DATABASE IF EXISTS refeitorio_ifs;

CREATE DATABASE refeitorio_ifs
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE refeitorio_ifs;


-- ============================================================
-- 2. TABELA CURSO
-- Relacionamento: Curso 1:N Aluno
-- ============================================================

CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    modalidade ENUM(
        'INTEGRADO',
        'SUBSEQUENTE',
        'SUPERIOR'
    ) NOT NULL
) ENGINE=InnoDB;


-- ============================================================
-- 3. TABELA ALUNO
-- Cada aluno pertence a um curso.
-- ============================================================

CREATE TABLE aluno (
    matricula CHAR(12) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    turno ENUM(
        'MATUTINO',
        'VESPERTINO',
        'NOTURNO'
    ) NOT NULL,
    id_curso INT NOT NULL,

    CONSTRAINT fk_aluno_curso
        FOREIGN KEY (id_curso)
        REFERENCES curso(id_curso)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================
-- 4. TABELA CARTAO_REFEITORIO
-- Relacionamento: Aluno 1:1 Cartão
-- ============================================================

CREATE TABLE cartao_refeitorio (
    id_cartao INT AUTO_INCREMENT PRIMARY KEY,
    matricula CHAR(12) NOT NULL UNIQUE,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    emitido_em DATE NOT NULL,

    CONSTRAINT fk_cartao_aluno
        FOREIGN KEY (matricula)
        REFERENCES aluno(matricula)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;


-- ============================================================
-- 5. TABELA ALIMENTO
-- ============================================================

CREATE TABLE alimento (
    id_alimento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL UNIQUE,
    categoria ENUM(
        'PRATO_PRINCIPAL',
        'ACOMPANHAMENTO',
        'SALADA',
        'SOBREMESA',
        'BEBIDA'
    ) NOT NULL,
    contem_gluten BOOLEAN NOT NULL DEFAULT FALSE,
    contem_lactose BOOLEAN NOT NULL DEFAULT FALSE
) ENGINE=InnoDB;


-- ============================================================
-- 6. TABELA CARDAPIO
-- Uma refeição corresponde a um dia e tipo.
-- ============================================================

CREATE TABLE cardapio (
    id_cardapio INT AUTO_INCREMENT PRIMARY KEY,
    data_refeicao DATE NOT NULL,
    tipo ENUM('ALMOCO', 'JANTAR') NOT NULL,
    vagas_total INT NOT NULL,
    vagas_disponiveis INT NOT NULL,

    CONSTRAINT uq_cardapio_dia
        UNIQUE (data_refeicao, tipo),

    CONSTRAINT ck_vagas
        CHECK (
            vagas_total > 0
            AND vagas_disponiveis >= 0
            AND vagas_disponiveis <= vagas_total
        )
) ENGINE=InnoDB;


-- ============================================================
-- 7. TABELA CARDAPIO_ALIMENTO
-- Relacionamento: Cardápio N:N Alimento
-- Tabela associativa.
-- ============================================================

CREATE TABLE cardapio_alimento (
    id_cardapio INT NOT NULL,
    id_alimento INT NOT NULL,

    PRIMARY KEY (id_cardapio, id_alimento),

    CONSTRAINT fk_ca_cardapio
        FOREIGN KEY (id_cardapio)
        REFERENCES cardapio(id_cardapio)
        ON DELETE CASCADE,

    CONSTRAINT fk_ca_alimento
        FOREIGN KEY (id_alimento)
        REFERENCES alimento(id_alimento)
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================
-- 8. TABELA RESERVA
-- Relacionamento: Aluno N:N Cardápio
-- ============================================================

CREATE TABLE reserva (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    matricula CHAR(12) NOT NULL,
    id_cardapio INT NOT NULL,

    status ENUM(
        'RESERVADA',
        'CONSUMIDA',
        'CANCELADA'
    ) NOT NULL DEFAULT 'RESERVADA',

    criada_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_reserva
        UNIQUE (matricula, id_cardapio),

    CONSTRAINT fk_reserva_aluno
        FOREIGN KEY (matricula)
        REFERENCES aluno(matricula)
        ON DELETE CASCADE,

    CONSTRAINT fk_reserva_cardapio
        FOREIGN KEY (id_cardapio)
        REFERENCES cardapio(id_cardapio)
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================
-- 9. ALTER TABLE
-- Adiciona o campo de observação ao cardápio.
-- ============================================================

ALTER TABLE cardapio
ADD COLUMN observacao VARCHAR(200) NULL;


-- ============================================================
-- 10. DROP TABLE
-- Cria e exclui uma tabela temporária de teste.
-- ============================================================

CREATE TABLE rascunho_teste (
    id INT
);

DROP TABLE rascunho_teste;


-- ============================================================
-- FIM DO ARQUIVO
-- ============================================================
