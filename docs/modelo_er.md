# Modelo de dados do DB_estudioXXI

Diagramas gerados a partir das 52 chaves estrangeiras de [`database/DB_estudioXXI.sql`](../database/DB_estudioXXI.sql). Cada diagrama mostra as tabelas de um módulo e as tabelas vizinhas às quais elas se ligam. A leitura é `PAI ||--o{ FILHO`: uma linha do pai para várias do filho.

## Cadastros e pessoas

Tabelas: `BARBEARIA`, `USUARIO`, `CLIENTE`, `FUNCIONARIO`, `GESTAO_BARBEARIA`, `ALOCACAO`

```mermaid
erDiagram
    BARBEARIA ||--o{ ALOCACAO : id_barbearia
    BARBEARIA ||--o{ GESTAO_BARBEARIA : id_barbearia
    FUNCIONARIO ||--o{ ALOCACAO : id_funcionario
    USUARIO ||--o{ CLIENTE : id_usuario
    USUARIO ||--o{ FUNCIONARIO : id_usuario
    USUARIO ||--o{ GESTAO_BARBEARIA : id_usuario
```

## Catálogo, combos e fidelidade

Tabelas: `SERVICO`, `OFERTA_SERVICO`, `PRECO_CLIENTE`, `COMBO`, `ITEM_COMBO`, `REGRA_BENEFICIO`, `SERVICO_BENEFICIO`, `CORTESIA`, `RESGATA_CORTESIA`

```mermaid
erDiagram
    ATENDIMENTO ||--o{ CORTESIA : id_atendimento
    BARBEARIA ||--o{ COMBO : id_barbearia
    BARBEARIA ||--o{ OFERTA_SERVICO : id_barbearia
    BARBEARIA ||--o{ REGRA_BENEFICIO : id_barbearia
    CLIENTE ||--o{ CORTESIA : id_cliente
    CLIENTE ||--o{ PRECO_CLIENTE : id_cliente
    COMBO ||--o{ ITEM_COMBO : id_combo
    CORTESIA ||--o{ RESGATA_CORTESIA : id_cortesia
    ITEM_AGENDAMENTO ||--o{ RESGATA_CORTESIA : id_item_agendamento
    OFERTA_SERVICO ||--o{ PRECO_CLIENTE : id_oferta
    REGRA_BENEFICIO ||--o{ CORTESIA : id_regra_beneficio
    REGRA_BENEFICIO ||--o{ SERVICO_BENEFICIO : id_regra_beneficio
    SERVICO ||--o{ ITEM_COMBO : id_servico
    SERVICO ||--o{ OFERTA_SERVICO : id_servico
    SERVICO ||--o{ SERVICO_BENEFICIO : id_servico
```

## Agendamento e atendimento

Tabelas: `AGENDAMENTO`, `ITEM_AGENDAMENTO`, `ATENDIMENTO`

```mermaid
erDiagram
    AGENDAMENTO ||--o{ ATENDIMENTO : id_agendamento
    AGENDAMENTO ||--o{ ITEM_AGENDAMENTO : id_agendamento
    ALOCACAO ||--o{ AGENDAMENTO : id_alocacao
    ALOCACAO ||--o{ ATENDIMENTO : id_alocacao
    CLIENTE ||--o{ AGENDAMENTO : id_cliente
    COMBO ||--o{ ITEM_AGENDAMENTO : id_combo
    OFERTA_SERVICO ||--o{ ITEM_AGENDAMENTO : id_oferta
    PRECO_CLIENTE ||--o{ ITEM_AGENDAMENTO : id_preco_cliente
```

## Compras, estoque e vendas

Tabelas: `FORNECEDOR`, `PRODUTO`, `COMPRA`, `ITEM_COMPRA`, `VENDA`, `ITEM_VENDA`, `MOVIMENTACAO_ESTOQUE`

```mermaid
erDiagram
    ALOCACAO ||--o{ MOVIMENTACAO_ESTOQUE : id_alocacao
    BARBEARIA ||--o{ COMPRA : id_barbearia
    BARBEARIA ||--o{ VENDA : id_barbearia
    CLIENTE ||--o{ VENDA : id_cliente
    COMPRA ||--o{ ITEM_COMPRA : id_compra
    FORNECEDOR ||--o{ COMPRA : id_fornecedor
    ITEM_COMPRA ||--o{ MOVIMENTACAO_ESTOQUE : id_item_compra
    ITEM_VENDA ||--o{ MOVIMENTACAO_ESTOQUE : id_item_venda
    PRODUTO ||--o{ ITEM_COMPRA : id_produto
    PRODUTO ||--o{ ITEM_VENDA : id_produto
    PRODUTO ||--o{ MOVIMENTACAO_ESTOQUE : id_produto
    VENDA ||--o{ ITEM_VENDA : id_venda
```

## Financeiro

Tabelas: `CONTA_PAGAR`, `PAGAMENTO`, `CONTA_RECEBER`, `RECEBIMENTO`, `DEVOLUCAO_RECEBIMENTO`, `CREDITO_CLIENTE`, `UTILIZACAO_CREDITO`

```mermaid
erDiagram
    ATENDIMENTO ||--o{ CONTA_RECEBER : id_atendimento
    ATENDIMENTO ||--o{ CREDITO_CLIENTE : id_atendimento
    BARBEARIA ||--o{ CONTA_PAGAR : id_barbearia
    CLIENTE ||--o{ CREDITO_CLIENTE : id_cliente
    COMPRA ||--o{ CONTA_PAGAR : id_compra
    CONTA_PAGAR ||--o{ PAGAMENTO : id_conta_pagar
    CONTA_RECEBER ||--o{ RECEBIMENTO : id_conta_receber
    CONTA_RECEBER ||--o{ UTILIZACAO_CREDITO : id_conta_receber
    CREDITO_CLIENTE ||--o{ UTILIZACAO_CREDITO : id_credito
    RECEBIMENTO ||--o{ DEVOLUCAO_RECEBIMENTO : id_recebimento
    VENDA ||--o{ CONTA_RECEBER : id_venda
```
