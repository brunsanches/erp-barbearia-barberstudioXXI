-- Confere a estrutura física de DB_estudioXXI: todas as linhas devem ter Esperado = Encontrado.
USE DB_estudioXXI;
GO

SELECT 
    Metrica = 'Tabelas Ativas', Esperado = 32, Encontrado = (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0)
UNION ALL SELECT 'Total de Colunas', 201, (SELECT COUNT(*) FROM sys.columns c JOIN sys.tables t ON c.object_id = t.object_id WHERE t.is_ms_shipped = 0)
UNION ALL SELECT 'Campos NOT NULL', 71, (SELECT COUNT(*) FROM sys.columns c JOIN sys.tables t ON c.object_id = t.object_id WHERE t.is_ms_shipped = 0 AND c.is_nullable = 0)
UNION ALL SELECT 'Chaves Primárias (PK)', 32, (SELECT COUNT(*) FROM sys.key_constraints WHERE type = 'PK')
UNION ALL SELECT 'Chaves Estrangeiras (FK)', 52, (SELECT COUNT(*) FROM sys.foreign_keys)
UNION ALL SELECT 'FKs NO ACTION', 50, (SELECT COUNT(*) FROM sys.foreign_keys WHERE delete_referential_action_desc = 'NO_ACTION')
UNION ALL SELECT 'FKs SET NULL', 2, (SELECT COUNT(*) FROM sys.foreign_keys WHERE delete_referential_action_desc = 'SET_NULL')
UNION ALL SELECT 'Constraints UNIQUE', 4, (SELECT COUNT(*) FROM sys.key_constraints WHERE type = 'UQ')
UNION ALL SELECT 'Índices Únicos Compostos', 5, (SELECT COUNT(*) FROM sys.indexes i JOIN sys.tables t ON i.object_id = t.object_id WHERE t.is_ms_shipped = 0 AND i.is_unique = 1 AND i.is_primary_key = 0 AND i.is_unique_constraint = 0)
UNION ALL SELECT 'Constraints CHECK', 9, (SELECT COUNT(*) FROM sys.check_constraints);
GO
