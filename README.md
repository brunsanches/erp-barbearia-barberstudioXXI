<div align="center">

# ERP Barbearia · Estúdio XXI

**Projeto acadêmico de faculdade (UNICID): banco de dados relacional em SQL Server e site em HTML e CSS para uma rede fictícia de barbearias.**

![SQL Server](https://img.shields.io/badge/Microsoft%20SQL%20Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![Projeto acadêmico](https://img.shields.io/badge/Projeto-Acad%C3%AAmico-success?style=for-the-badge)

<img src="docs/assets/site-demo.gif" alt="Páginas do site do Studio XXI" width="720">

</div>

## Sobre o projeto

Trabalho em grupo desenvolvido na graduação em Engenharia de Software da UNICID, em duas disciplinas que tratam do mesmo negócio, uma barbearia:

| Parte | Disciplina | O que é | Onde está |
| :--- | :--- | :--- | :--- |
| **Banco de dados** | Modelagem de Dados | Modelo físico em T-SQL com 32 tabelas, 52 chaves estrangeiras, regras de integridade e carga de dados de teste | [`database/`](database/) |
| **Site** | Desenvolvimento Front-End para Web | 10 páginas em HTML5 e CSS, sem JavaScript, com validação nativa de formulários | [`site/`](site/) |

O site não se conecta ao banco: ele reproduz na interface algumas regras de negócio do modelo de dados. Os detalhes do front-end, a divisão de tarefas do grupo e o diário de bordo estão no [README do site](site/README.md).

> **Dados fictícios.** Nomes, e-mails, telefones, documentos, preços e valores deste repositório foram criados para o trabalho e não pertencem a pessoas ou empresas reais.

## Estrutura do repositório

```text
.
├── database/
│   ├── DB_estudioXXI.sql       cria o banco, as 32 tabelas, as regras e os dados de teste
│   ├── validacao.sql           confere os totais da estrutura criada
│   └── consultas_exemplo.sql   consultas de análise sobre os dados de teste
├── docs/
│   ├── modelo_er.md            diagramas de relacionamento por módulo
│   └── assets/
└── site/                       front-end do Studio XXI (abra site/home.html)
```

## Banco de dados em números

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

## Arquitetura modular (32 tabelas)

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

## Principais regras de integridade

1. **Origem Exclusiva em Contas a Receber (`CK_CONTA_RECEBER_ORIGEM_XOR`):**  
   Toda conta a receber deve possuir **exatamente uma** origem: ou provém de um `id_atendimento` ou de uma `id_venda` (nunca ambos e nunca nenhum).
2. **Controle de Origem no Estoque (`CK_MOVIMENTACAO_ORIGEM`):**  
   Uma movimentação de estoque não pode referenciar simultaneamente uma compra e uma venda (`id_item_compra IS NULL OR id_item_venda IS NULL`), permitindo ambos nulos para ajustes ou consumo interno.
3. **Validação de Valores e Percentuais:**  
   * Quantidades movimentadas, pagamentos e recebimentos exigem valores estritamente positivos (`> 0`).
   * Contas a pagar e a receber exigem valores não negativos (`>= 0`).
   * Percentuais de desconto em combos e itens de agendamento são restritos ao intervalo `BETWEEN 0 AND 100`.
4. **Unicidade Composta (`UNIQUE INDEX`):**  
   Impede a repetição do mesmo serviço dentro de um combo, na mesma regra de benefício ou no mesmo agendamento, bem como o mesmo produto duplicado na mesma nota de compra ou venda.

O relacionamento entre as tabelas está desenhado por módulo em [docs/modelo_er.md](docs/modelo_er.md).

## Como executar o banco

**Pré-requisitos:** Microsoft SQL Server 2022 (Express ou Developer) e SQL Server Management Studio, Azure Data Studio ou `sqlcmd`. O script usa o nível de compatibilidade 160, do SQL Server 2022.

1. Abra [`database/DB_estudioXXI.sql`](database/DB_estudioXXI.sql) e execute o arquivo inteiro. Ele cria o banco `DB_estudioXXI` na pasta de dados padrão da instância, as 32 tabelas, as restrições e insere 234 linhas de teste.
2. Execute [`database/validacao.sql`](database/validacao.sql). Em todas as linhas, a coluna `Encontrado` deve ser igual à coluna `Esperado`.
3. Execute [`database/consultas_exemplo.sql`](database/consultas_exemplo.sql) para explorar os dados.

Pela linha de comando:

```bash
sqlcmd -S localhost -E -i database/DB_estudioXXI.sql
sqlcmd -S localhost -E -i database/validacao.sql
```

## Consultas de exemplo

O arquivo [`database/consultas_exemplo.sql`](database/consultas_exemplo.sql) traz cinco consultas: faturamento e ticket médio por unidade, serviços mais agendados, situação das contas a receber, recebimentos por forma de pagamento e agenda por profissional. Exemplo:

```sql
SELECT
    b.nm_barbearia,
    COUNT(*)                   AS atendimentos,
    SUM(a.valor_total_cobrado) AS faturamento_servicos
FROM dbo.ATENDIMENTO a
JOIN dbo.ALOCACAO  al ON al.id_alocacao = a.id_alocacao
JOIN dbo.BARBEARIA b  ON b.id_barbearia = al.id_barbearia
GROUP BY b.nm_barbearia
ORDER BY faturamento_servicos DESC;
```

| nm_barbearia | atendimentos | faturamento_servicos |
| :--- | :---: | ---: |
| Estúdio XXI - Matriz Centro | 4 | 230.00 |
| Estúdio XXI - Unidade Jardins | 2 | 173.25 |
| Estúdio XXI - Unidade Moema | 1 | 118.90 |

## Como abrir o site

Abra [`site/home.html`](site/home.html) no navegador. Não é preciso instalar nada.

| Home | Agendamentos |
| :---: | :---: |
| <img src="site/docs/evidencias/revisao_2026-11-07/home_1280.png" alt="Página inicial" width="400"> | <img src="site/docs/evidencias/revisao_2026-11-07/agendamentos_1280.png" alt="Página de agendamentos" width="400"> |

## Limitações

* Projeto de estudo: o banco não tem procedures, triggers nem camada de aplicação, e o site não grava dados.
* A coluna `senha_hash` dos dados de teste contém apenas textos de exemplo, não hashes reais.
* O site trata de uma única unidade (Studio XXI), enquanto o banco modela uma rede com várias unidades.

## Autor

**Bruno dos Santos Sanches**, líder do grupo. Os demais integrantes e suas contribuições estão no [README do site](site/README.md#integrantes-e-divisão-de-tarefas).

[LinkedIn](https://www.linkedin.com/in/bruno-dos-santos-sanches/) · [GitHub](https://github.com/brunsanches) · brunosanches0816@gmail.com
