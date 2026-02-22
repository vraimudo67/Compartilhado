-- Criar o Login no SQL Server
USE master;
GO

CREATE LOGIN usuario_app
WITH PASSWORD = 'SenhaForte@123',
CHECK_POLICY = ON;
GO


-- Crie o usuário dentro do banco de dados
USE BD_SECURE;
GO

CREATE USER usuario_app FOR LOGIN usuario_app;
GO

-- Acesso total ao banco (não recomendado para produção)
ALTER ROLE db_owner ADD MEMBER usuario_app;

-- Permissões mais comuns (recomendadas)
ALTER ROLE db_datareader ADD MEMBER usuario_app; -- SELECT
ALTER ROLE db_datawriter ADD MEMBER usuario_app; -- INSERT, UPDATE, DELETE

-- Permissões específicas (exemplo)
GRANT SELECT, INSERT ON dbo.Clientes TO usuario_app;


-- Verificar se funcionou
SELECT name FROM sys.database_principals WHERE name = 'usuario_app';

-- Testar login
EXECUTE AS USER = 'usuario_app';
SELECT USER_NAME();
REVERT;
