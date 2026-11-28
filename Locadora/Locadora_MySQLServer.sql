
-- ==================================================
-- BANCO DE DADOS: LOCADORA
-- SGBD: Microsoft SQL Server
-- Disciplina: 3PBD - FAETERJ
-- ==================================================


-- 1. Criacao do banco de dados

IF DB_ID('Locadora') IS NULL
BEGIN
    CREATE DATABASE Locadora;
END;
GO

USE Locadora;
GO


-- ==================================================
-- 2. Criacao da tabela Cliente
-- ==================================================

IF OBJECT_ID('dbo.Cliente', 'U') IS NULL
BEGIN

    CREATE TABLE dbo.Cliente (
        id BIGINT IDENTITY(1,1) NOT NULL,
        Cliente_Id VARCHAR(30) NULL,
        Loja_origem VARCHAR(100) NULL,
        Nome VARCHAR(150) NULL,
        CPF VARCHAR(11) NULL,
        CNH_validade DATE NULL,
        Endereco VARCHAR(255) NULL,
        E_mail VARCHAR(150) NULL,
        Telefone VARCHAR(20) NULL,
        Data_nascimento DATE NULL,
        CNH_numero VARCHAR(20) NULL,
        Nacionalidade VARCHAR(60) NULL,
        Habilitacao_internacional VARCHAR(10) NULL,

        PRIMARY KEY (id)
    );

END;
GO


-- ==================================================
-- 3. Insercao dos clientes ficticios
-- ==================================================

IF NOT EXISTS (SELECT 1 FROM dbo.Cliente)
BEGIN

    SET IDENTITY_INSERT dbo.Cliente ON;

    INSERT INTO dbo.Cliente (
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
    VALUES
    (
        2,
        'CLI003',
        'Sao Paulo',
        'Ricardo Almeida',
        '23456789012',
        '2031-09-20',
        'Rua Paulista, 350',
        'ricardo@example.com',
        '11999990003',
        '1988-08-25',
        '10000000003',
        'Brasileira',
        'Nao'
    ),
    (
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
    ),
    (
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
    ),
    (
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
    );

    SET IDENTITY_INSERT dbo.Cliente OFF;

END;
GO


-- ==================================================
-- 4. PROCEDIMENTO: INCLUIR CLIENTE
-- ==================================================

CREATE OR ALTER PROCEDURE dbo.incluirCliente
    @p_Cliente_Id VARCHAR(30),
    @p_Loja_origem VARCHAR(100),
    @p_Nome VARCHAR(150),
    @p_CPF VARCHAR(11),
    @p_CNH_validade DATE,
    @p_Endereco VARCHAR(255),
    @p_E_mail VARCHAR(150),
    @p_Telefone VARCHAR(20),
    @p_Data_nascimento DATE,
    @p_CNH_numero VARCHAR(20),
    @p_Nacionalidade VARCHAR(60),
    @p_Habilitacao_internacional VARCHAR(10)
AS
BEGIN

    SET NOCOUNT ON;

    INSERT INTO dbo.Cliente (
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
        @p_Cliente_Id,
        @p_Loja_origem,
        @p_Nome,
        @p_CPF,
        @p_CNH_validade,
        @p_Endereco,
        @p_E_mail,
        @p_Telefone,
        @p_Data_nascimento,
        @p_CNH_numero,
        @p_Nacionalidade,
        @p_Habilitacao_internacional
    );

END;
GO


-- ==================================================
-- 5. PROCEDIMENTO: EXCLUIR CLIENTE
-- ==================================================

CREATE OR ALTER PROCEDURE dbo.excluirCliente
    @p_id BIGINT
AS
BEGIN

    SET NOCOUNT ON;

    DELETE FROM dbo.Cliente
    WHERE id = @p_id;

END;
GO


-- ==================================================
-- 6. PROCEDIMENTO: CONSULTAR CLIENTE
-- ==================================================

CREATE OR ALTER PROCEDURE dbo.consultarCliente
    @p_id BIGINT = NULL
AS
BEGIN

    SET NOCOUNT ON;

    IF @p_id IS NULL
    BEGIN

        SELECT * FROM dbo.Cliente;

    END
    ELSE
    BEGIN

        SELECT * FROM dbo.Cliente
        WHERE id = @p_id;

    END;

END;
GO


-- ==================================================
-- 7. CONSULTA DOS CLIENTES CADASTRADOS
-- ==================================================

EXEC dbo.consultarCliente;
GO


-- ==================================================
-- FIM DO SCRIPT
-- ==================================================
