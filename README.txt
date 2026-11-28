
# Locadora - Banco de Dados

## 1. Identificação

- Instituição: FAETERJ
- Curso: Análise e Desenvolvimento de Sistemas
- Disciplina: 3PBD
- Aluno: Frederico Rogério Ferreira
- Ano: 2026

## 2. Objetivo

Desenvolver um banco de dados para o gerenciamento
de clientes de uma locadora, permitindo operações
de inclusão, exclusão e consulta de registros
por meio de procedimentos armazenados
(Stored Procedures).

## 3. Arquivos do projeto

- `Locadora_MySQL.sql`: versão para MySQL.
- `Locadora_SQLServer.sql`: versão para Microsoft SQL Server.
- `README.md`: documentação e instruções de execução.

As duas versões foram desenvolvidas para oferecer
as mesmas funcionalidades. É necessário executar
apenas o arquivo correspondente ao SGBD utilizado.

- A versão MySQL foi executada e testada com sucesso
  no macOS utilizando o MySQL Workbench.
- Os procedimentos de inclusão, exclusão e consulta
  foram validados.

## 4. Estrutura do banco de dados

- Banco de dados: Locadora
- Tabela: Cliente
- Chave primária: id
- Identificador com incremento automático
- Quantidade de campos: 13
- Registros fictícios iniciais: 4

### Campos da tabela Cliente

| Campo | Tipo | Descrição |
|---|---|---|
| id | BIGINT | Chave primária |
| Cliente_Id | VARCHAR(30) | Código do cliente |
| Loja_origem | VARCHAR(100) | Loja de origem |
| Nome | VARCHAR(150) | Nome do cliente |
| CPF | VARCHAR(11) | CPF |
| CNH_validade | DATE | Validade da habilitação |
| Endereco | VARCHAR(255) | Endereço |
| E_mail | VARCHAR(150) | E-mail |
| Telefone | VARCHAR(20) | Telefone |
| Data_nascimento | DATE | Data de nascimento |
| CNH_numero | VARCHAR(20) | Número da habilitação |
| Nacionalidade | VARCHAR(60) | Nacionalidade |
| Habilitacao_internacional | VARCHAR(10) | Habilitação internacional |

## 5. Funcionalidades

### Procedimentos armazenados

| Procedimento | Funcionalidade |
|---|---|
| incluirCliente | Cadastrar um novo cliente |
| excluirCliente | Excluir um cliente pelo ID |
| consultarCliente | Consultar um ou todos os clientes |

## 6. Execução no MySQL

### Requisitos

- MySQL 8.0 ou posterior.
- MySQL Workbench ou outro cliente compatível.
- Usuário com permissões para criação do banco,
  tabelas e procedimentos.

### Instalação

1. Abrir o MySQL Workbench.
2. Conectar ao servidor MySQL.
3. Abrir o arquivo Locadora_MySQL.sql.
4. Executar o script completo.

### Selecionar o banco

```sql
USE Locadora;
```

### Consultar todos os clientes

```sql
CALL consultarCliente(NULL);
```

### Consultar um cliente específico

```sql
CALL consultarCliente(2);
```

### Incluir um cliente

```sql
CALL incluirCliente(
    'CLI006',
    'Rio de Janeiro',
    'Ana Martins',
    '56789012345',
    '2032-10-20',
    'Rua D, 200',
    'ana@example.com',
    '21999990006',
    '1994-05-15',
    '10000000006',
    'Brasileira',
    'Sim'
);
```

### Excluir um cliente

```sql
CALL excluirCliente(5);
```

### Consultar diretamente a tabela

```sql
SELECT * FROM Cliente;
```

## 7. Execução no Microsoft SQL Server

### Requisitos

- Microsoft SQL Server 2016 SP1 ou posterior.
- SQL Server Management Studio (SSMS).
- Usuário com permissões para criação do banco,
  tabelas e procedimentos.

### Instalação

1. Abrir o SQL Server Management Studio.
2. Conectar ao servidor.
3. Abrir o arquivo Locadora_SQLServer.sql.
4. Executar o script completo.

### Selecionar o banco

```sql
USE Locadora;
GO
```

### Consultar todos os clientes

```sql
EXEC dbo.consultarCliente;
```

### Consultar um cliente específico

```sql
EXEC dbo.consultarCliente @p_id = 2;
```

### Incluir um cliente

```sql
EXEC dbo.incluirCliente
    'CLI006',
    'Rio de Janeiro',
    'Ana Martins',
    '56789012345',
    '2032-10-20',
    'Rua D, 200',
    'ana@example.com',
    '21999990006',
    '1994-05-15',
    '10000000006',
    'Brasileira',
    'Sim';
```

### Excluir um cliente

```sql
EXEC dbo.excluirCliente @p_id = 5;
```

### Consultar diretamente a tabela

```sql
SELECT * FROM dbo.Cliente;
```

## 8. Compatibilidade

| Característica | MySQL | SQL Server |
|---|---|---|
| Incremento automático | AUTO_INCREMENT | IDENTITY |
| Execução de procedimentos | CALL | EXEC |
| Separação de comandos | DELIMITER | GO |
| Parâmetros | IN | @parametro |

## 9. Observações

- Todos os dados cadastrados são fictícios.
- O projeto possui finalidade exclusivamente acadêmica.
- Os scripts não excluem automaticamente tabelas existentes.
- Os registros iniciais são inseridos somente quando
  a tabela Cliente está vazia.
- Os exemplos de inclusão e exclusão modificam os
  registros do banco.
- A implementação original em MySQL foi testada no macOS.
- A versão simplificada do MySQL ainda requer novo teste.
- A versão SQL Server foi adaptada para T-SQL e revisada,
  mas ainda não foi testada nesse SGBD.
