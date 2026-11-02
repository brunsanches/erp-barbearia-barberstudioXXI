# 💈 ERP Barbearia — Estúdio XXI (`DB_estudioXXI`)

![SQL Server](https://img.shields.io/badge/Microsoft%20SQL%20Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Status](https://img.shields.io/badge/Modelo%20L%C3%B3gico-V3%20Validado-success?style=for-the-badge)

Repositório oficial de banco de dados do sistema **ERP Barbearia — Estúdio XXI**, desenvolvido em **T-SQL (Microsoft SQL Server)**. O projeto contempla toda a modelagem física, regras de negócio, integridade referencial, controle de estoque, agendamento multiunidade e rastreabilidade financeira completa.

---

## Métricas de Arquitetura e Auditoria (Modelo V3)

O esquema físico foi construído e auditado com **100% de aderência** às especificações do Modelo Lógico V3:

| Componente Estrutural | Total Esperado | Regra / Detalhamento |
| :--- | :---: | :--- |
| **Tabelas Físicas (`dbo`)** | **32** | Distribuídas em 8 lotes funcionais |
| **Total de Colunas (Atributos)** | **201** | Tipagem estrita (`DECIMAL`, `DATETIME2(0)`, `VARCHAR`/`NVARCHAR`) |
| **Colunas Obrigatórias (`NOT NULL`)** | **71** | Chaves primárias e vínculos obrigatórios |
| **Colunas Opcionais (`NULL`)** | **130** | Atributos descritivos e chaves estrangeiras opcionais |
| **Chaves Primárias (`PRIMARY KEY`)** | **32** | 31 simples e 1 composta (`RESGATA_CORTESIA`) |
| **Chaves Estrangeiras (`FOREIGN KEY`)** | **52** | Integridade referencial completa |
| ├─ *Política `ON DELETE NO ACTION`* | **50** | Preservação de histórico operacional e financeiro |
| ├─ *Política `ON DELETE SET NULL`* | **2** | Apenas em `COMPRA.id_fornecedor` e `VENDA.id_cliente` |
| └─ *Política `ON DELETE CASCADE`* | **0** | Proibido por regra de negócio (inativação lógica) |
| **Restrições `UNIQUE` Individuais** | **4** | `USUARIO.email_login`, `ATENDIMENTO.id_agendamento` e `RESGATA_CORTESIA` |
| **Índices Únicos Compostos (`UX`)** | **5** | Prevenção de duplicidade em tabelas associativas |
| **Restrições de Domínio (`CHECK`)** | **9** | Validação de origens exclusivas (`XOR`), saldos e descontos |

---

##  Arquitetura Modular (As 32 Tabelas)

O banco de dados está organizado em **8 lotes topológicos** para respeitar a hierarquia de dependências das chaves estrangeiras:

### 1. Cadastros Base e Entidades Independentes
* `dbo.BARBEARIA` — Unidades da rede (Matriz e Filiais).
* `dbo.USUARIO` — Cadastro centralizado de credenciais e perfis de acesso.
* `dbo.SERVICO` — Catálogo padronizado de serviços (`CABELO`, `BARBA`, `SOBRANCELHA`).
* `dbo.FORNECEDOR` — Parceiros comerciais de suprimentos e cosméticos.

### 2. Produtos e Especializações de Pessoal
* `dbo.PRODUTO` — Itens de revenda e insumos de consumo interno.
* `dbo.CLIENTE` — Especialização `1:1` de `USUARIO` para clientes.
* `dbo.FUNCIONARIO` — Especialização `1:1` de `USUARIO` para barbeiros e equipe.
* `dbo.GESTAO_BARBEARIA` — Vínculo histórico de administradores e gerentes por unidade.

### 3. Alocação Operacional e Catálogo Comercial
* `dbo.ALOCACAO` — Lotação de profissionais por barbearia e função.
* `dbo.OFERTA_SERVICO` — Preço e duração estimada de cada serviço por unidade.
* `dbo.PRECO_CLIENTE` — Acordos comerciais, convênios e tabelas congeladas por cliente.
* `dbo.COMBO` — Pacotes promocionais de serviços por barbearia.

### 4. Fidelidade, Benefícios e Agendamento Base
* `dbo.ITEM_COMBO` — Composição de serviços dentro de cada combo.
* `dbo.REGRA_BENEFICIO` — Campanhas de fidelidade (ex.: a cada 10 cortes, 1 cortesia).
* `dbo.SERVICO_BENEFICIO` — Serviços elegíveis para resgate em cada regra de benefício.
* `dbo.AGENDAMENTO` — Marcação de horários vinculando cliente e profissional alocado.

### 5. Execução de Serviços, Atendimento e Cortesias
* `dbo.ITEM_AGENDAMENTO` — Serviços executados com preservação de preço, duração e desconto históricos.
* `dbo.ATENDIMENTO` — Registro de conclusão do agendamento e valor final cobrado.
* `dbo.CORTESIA` — Concessão de benefícios conquistados pelos clientes.
* `dbo.RESGATA_CORTESIA` — Associativa `1:1` de abate de cortesia no item do agendamento.

### 6. Suprimentos, Compras e Contas a Pagar
* `dbo.COMPRA` — Pedidos de reposição de estoque junto aos fornecedores.
* `dbo.ITEM_COMPRA` — Produtos adquiridos, quantidades e custos unitários.
* `dbo.CONTA_PAGAR` — Obrigações financeiras (faturas de compra ou despesas fixas prediais).
* `dbo.PAGAMENTO` — Liquidação financeira das contas a pagar.

### 7. Vendas de Balcão, Estoque e Contas a Receber
* `dbo.VENDA` — Comercialização de produtos (permite venda avulsa sem cliente identificado).
* `dbo.ITEM_VENDA` — Itens vendidos com preço unitário praticado na ocasião.
* `dbo.MOVIMENTACAO_ESTOQUE` — Entradas por compra, baixas por venda e consumo interno de bancada.
* `dbo.CONTA_RECEBER` — Títulos a receber gerados por atendimento ou venda de produtos.

### 8. Liquidação Financeira, Estornos e Créditos
* `dbo.RECEBIMENTO` — Entradas de caixa (`QUITACAO` ou `COBRANCA_INDEVIDA`) e taxas de operadora.
* `dbo.DEVOLUCAO_RECEBIMENTO` — Rastreabilidade de estornos e devoluções ao cliente.
* `dbo.CREDITO_CLIENTE` — Saldo de crédito comercial gerado em favor do cliente.
* `dbo.UTILIZACAO_CREDITO` — Abatimento de créditos disponíveis em contas a receber.

---

##  Principais Regras de Integridade Implementadas

1. **Origem Exclusiva em Contas a Receber (`CK_CONTA_RECEBER_ORIGEM_XOR`):**  
   Toda conta a receber deve possuir **exatamente uma** origem: ou provém de um `id_atendimento` ou de uma `id_venda` (nunca ambos e nunca nenhum).
2. **Controle de Origem no Estoque (`CK_MOVIMENTACAO_ORIGEM`):**  
   Uma movimentação de estoque não pode referenciar simultaneamente uma compra e uma venda (`id_item_compra IS NULL OR id_item_venda IS NULL`), permitindo ambos nulos para ajustes ou consumo interno.
3. **Validação de Valores e Percentuais:**  
   * Quantidades movimentadas, pagamentos e recebimentos exigem valores estritamente positivos (`> 0`).
   * Contas a pagar e a receber exigem valores não negativos (`>= 0`).
   * Percentuais de desconto em combos e itens de agendamento são restritos ao intervalo `BETWEEN 0 AND 100`.
4. ** Unicidade Composta (`UNIQUE INDEX`):**  
   Impede a repetição do mesmo serviço dentro de um combo, na mesma regra de benefício ou no mesmo agendamento, bem como o mesmo produto duplicado na mesma nota de compra ou venda.

---

##  Como Executar o Projeto

### Pré-requisitos
* **Microsoft SQL Server** (Express, Developer ou Standard — 2019 ou superior).
* **SQL Server Management Studio (SSMS)** ou Azure Data Studio.

### Passo a Passo de Instalação
1. Clone este repositório no seu computador:
   ```bash
   git clone [https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git](https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git)
   ```
2. Abra o **SQL Server Management Studio (SSMS)** e conecte-se à sua instância local (`localhost`).
3. Execute os scripts na seguinte ordem:
   * **1º Estrutura Física (DDL):** Execute os lotes de criação do banco `DB_estudioXXI` e das 32 tabelas.
   * **2º Regras Complementares:** Execute o script de `CHECK CONSTRAINTS` e `UNIQUE INDEXES`.
   * **3º Carga de Dados (DML - Opcional):** Execute os scripts de `INSERT INTO` (Lotes 1 e 2) para popular o banco com dados de teste.

---

##  Script de Validação Rápida

Após criar o banco, execute a consulta abaixo no SSMS para auditar todos os indicadores da estrutura física:

```sql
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
```

---


Projeto acadêmico/profissional de modelagem e implementação de banco de dados relacional para gestão de redes de barbearias.
