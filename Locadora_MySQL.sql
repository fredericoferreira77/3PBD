
-- ==================================================
-- BANCO DE DADOS: LOCADORA
-- SGBD: MySQL
-- Disciplina: 3PBD - FAETERJ
-- ==================================================


-- 1. Criacao do banco de dados

CREATE DATABASE IF NOT EXISTS Locadora
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE Locadora;


-- ==================================================
-- 2. Criacao da tabela Cliente
-- ==================================================

CREATE TABLE IF NOT EXISTS Cliente (
    id BIGINT NOT NULL AUTO_INCREMENT,
    Cliente_Id VARCHAR(30) DEFAULT NULL,
    Loja_origem VARCHAR(100) DEFAULT NULL,
    Nome VARCHAR(150) DEFAULT NULL,
    CPF VARCHAR(11) DEFAULT NULL,
    CNH_validade DATE DEFAULT NULL,
    Endereco VARCHAR(255) DEFAULT NULL,
    E_mail VARCHAR(150) DEFAULT NULL,
    Telefone VARCHAR(20) DEFAULT NULL,
    Data_nascimento DATE DEFAULT NULL,
    CNH_numero VARCHAR(20) DEFAULT NULL,
    Nacionalidade VARCHAR(60) DEFAULT NULL,
    Habilitacao_internacional VARCHAR(10) DEFAULT NULL,
    
    PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=6;


-- ==================================================
-- 3. Insercao dos clientes ficticios
-- ==================================================

INSERT INTO Cliente (
    id,
    Cliente_Id,
    Loja_origem,
    Nome,
    CPF,
    CNH_validade,
    Endereco,
    E_mail,
    Telefone,
    Data_nascimento,
    CNH_numero,
    Nacionalidade,
    Habilitacao_internacional
)
SELECT *
FROM (
    SELECT
        2 AS id,
        'CLI003' AS Cliente_Id,
        'Sao Paulo' AS Loja_origem,
        'Ricardo Almeida' AS Nome,
        '23456789012' AS CPF,
        '2031-09-20' AS CNH_validade,
        'Rua Paulista, 350' AS Endereco,
        'ricardo@example.com' AS E_mail,
        '11999990003' AS Telefone,
        '1988-08-25' AS Data_nascimento,
        '10000000003' AS CNH_numero,
        'Brasileira' AS Nacionalidade,
        'Nao' AS Habilitacao_internacional

    UNION ALL

    SELECT
        3,
        'CLI004',
        'Belo Horizonte',
        'Camila Oliveira',
        '34567890123',
        '2029-12-10',
        'Rua das Acacias, 85',
        'camila@example.com',
        '31999990004',
        '1995-11-12',
        '10000000004',
        'Brasileira',
        'Sim'

    UNION ALL

    SELECT
        4,
        'CLI001',
        'Rio de Janeiro',
        'Joao Silva',
        '11111111111',
        '2030-05-20',
        'Rua A, 100',
        'joao@example.com',
        '21999990001',
        '1985-03-15',
        '10000000001',
        'Brasileira',
        'Nao'

    UNION ALL

    SELECT
        5,
        'CLI005',
        'Curitiba',
        'Lucas Pereira',
        '45678901234',
        '2032-03-15',
        'Rua das Palmeiras, 150',
        'lucas@example.com',
        '41999990005',
        '1993-06-20',
        '10000000005',
        'Brasileira',
        'Nao'
) AS dados
WHERE NOT EXISTS (
    SELECT 1 FROM Cliente
);


-- ==================================================
-- 4. PROCEDIMENTO: INCLUIR CLIENTE
-- ==================================================

DROP PROCEDURE IF EXISTS incluirCliente;

DELIMITER $$

CREATE PROCEDURE incluirCliente(
    IN p_Cliente_Id VARCHAR(30),
    IN p_Loja_origem VARCHAR(100),
    IN p_Nome VARCHAR(150),
    IN p_CPF VARCHAR(11),
    IN p_CNH_validade DATE,
    IN p_Endereco VARCHAR(255),
    IN p_E_mail VARCHAR(150),
    IN p_Telefone VARCHAR(20),
    IN p_Data_nascimento DATE,
    IN p_CNH_numero VARCHAR(20),
    IN p_Nacionalidade VARCHAR(60),
    IN p_Habilitacao_internacional VARCHAR(10)
)
BEGIN

    INSERT INTO Cliente (
        Cliente_Id,
        Loja_origem,
        Nome,
        CPF,
        CNH_validade,
        Endereco,
        E_mail,
        Telefone,
        Data_nascimento,
        CNH_numero,
        Nacionalidade,
        Habilitacao_internacional
    )
    VALUES (
        p_Cliente_Id,
        p_Loja_origem,
        p_Nome,
        p_CPF,
        p_CNH_validade,
        p_Endereco,
        p_E_mail,
        p_Telefone,
        p_Data_nascimento,
        p_CNH_numero,
        p_Nacionalidade,
        p_Habilitacao_internacional
    );

END $$

DELIMITER ;


-- ==================================================
-- 5. PROCEDIMENTO: EXCLUIR CLIENTE
-- ==================================================

DROP PROCEDURE IF EXISTS excluirCliente;

DELIMITER $$

CREATE PROCEDURE excluirCliente(
    IN p_id BIGINT
)
BEGIN

    DELETE FROM Cliente
    WHERE id = p_id;

END $$

DELIMITER ;


-- ==================================================
-- 6. PROCEDIMENTO: CONSULTAR CLIENTE
-- ==================================================

DROP PROCEDURE IF EXISTS consultarCliente;

DELIMITER $$

CREATE PROCEDURE consultarCliente(
    IN p_id BIGINT
)
BEGIN

    IF p_id IS NULL THEN

        SELECT * FROM Cliente;

    ELSE

        SELECT * FROM Cliente
        WHERE id = p_id;

    END IF;

END $$

DELIMITER ;


-- ==================================================
-- 7. CONSULTA DOS CLIENTES CADASTRADOS
-- ==================================================

CALL consultarCliente(NULL);


-- ==================================================
-- FIM DO SCRIPT
-- ==================================================

