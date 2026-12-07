USE [master]
GO
/****** Objeto:  Database [DB_estudioXXI]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE DATABASE [DB_estudioXXI]
GO
ALTER DATABASE [DB_estudioXXI] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [DB_estudioXXI].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [DB_estudioXXI] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET ARITHABORT OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [DB_estudioXXI] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [DB_estudioXXI] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [DB_estudioXXI] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET  ENABLE_BROKER 
GO
ALTER DATABASE [DB_estudioXXI] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [DB_estudioXXI] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [DB_estudioXXI] SET  MULTI_USER 
GO
ALTER DATABASE [DB_estudioXXI] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [DB_estudioXXI] SET DB_CHAINING OFF 
GO
ALTER DATABASE [DB_estudioXXI] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [DB_estudioXXI] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [DB_estudioXXI] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [DB_estudioXXI] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [DB_estudioXXI] SET QUERY_STORE = ON
GO
ALTER DATABASE [DB_estudioXXI] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [DB_estudioXXI]
GO
/****** Objeto:  Table [dbo].[AGENDAMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AGENDAMENTO](
	[id_agendamento] [int] IDENTITY(1,1) NOT NULL,
	[dt_hora_inicio] [datetime2](0) NULL,
	[st_agendamento] [varchar](30) NULL,
	[id_cliente] [int] NOT NULL,
	[id_alocacao] [int] NOT NULL,
 CONSTRAINT [PK_AGENDAMENTO] PRIMARY KEY CLUSTERED 
(
	[id_agendamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ALOCACAO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ALOCACAO](
	[id_alocacao] [int] IDENTITY(1,1) NOT NULL,
	[funcao] [nvarchar](120) NULL,
	[dt_inicio] [datetime2](0) NULL,
	[dt_fim] [datetime2](0) NULL,
	[st_alocacao] [varchar](30) NULL,
	[id_barbearia] [int] NOT NULL,
	[id_funcionario] [int] NOT NULL,
 CONSTRAINT [PK_ALOCACAO] PRIMARY KEY CLUSTERED 
(
	[id_alocacao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ATENDIMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ATENDIMENTO](
	[id_atendimento] [int] IDENTITY(1,1) NOT NULL,
	[dt_atendimento] [datetime2](0) NULL,
	[valor_total_cobrado] [decimal](14, 2) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_agendamento] [int] NOT NULL,
	[id_alocacao] [int] NOT NULL,
 CONSTRAINT [PK_ATENDIMENTO] PRIMARY KEY CLUSTERED 
(
	[id_atendimento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[BARBEARIA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[BARBEARIA](
	[id_barbearia] [int] IDENTITY(1,1) NOT NULL,
	[nm_barbearia] [nvarchar](120) NULL,
	[tipo_pessoa] [varchar](30) NULL,
	[documento] [varchar](20) NULL,
	[telefone] [varchar](20) NULL,
	[email] [varchar](254) NULL,
	[endereco] [nvarchar](255) NULL,
	[dt_cadastro] [datetime2](0) NULL,
	[st_barbearia] [varchar](30) NULL,
 CONSTRAINT [PK_BARBEARIA] PRIMARY KEY CLUSTERED 
(
	[id_barbearia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[CLIENTE]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CLIENTE](
	[id_usuario] [int] NOT NULL,
 CONSTRAINT [PK_CLIENTE] PRIMARY KEY CLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[COMBO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[COMBO](
	[id_combo] [int] IDENTITY(1,1) NOT NULL,
	[nm_combo] [nvarchar](120) NULL,
	[percentual_desconto] [decimal](5, 2) NULL,
	[dt_inicio] [datetime2](0) NULL,
	[dt_fim] [datetime2](0) NULL,
	[st_combo] [varchar](30) NULL,
	[id_barbearia] [int] NOT NULL,
 CONSTRAINT [PK_COMBO] PRIMARY KEY CLUSTERED 
(
	[id_combo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[COMPRA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[COMPRA](
	[id_compra] [int] IDENTITY(1,1) NOT NULL,
	[dt_compra] [datetime2](0) NULL,
	[st_compra] [varchar](30) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_barbearia] [int] NOT NULL,
	[id_fornecedor] [int] NULL,
 CONSTRAINT [PK_COMPRA] PRIMARY KEY CLUSTERED 
(
	[id_compra] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[CONTA_PAGAR]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CONTA_PAGAR](
	[id_conta_pagar] [int] IDENTITY(1,1) NOT NULL,
	[descricao] [nvarchar](500) NULL,
	[categoria] [nvarchar](120) NULL,
	[nr_parcela] [int] NULL,
	[valor_devido] [decimal](14, 2) NULL,
	[dt_vencimento] [datetime2](0) NULL,
	[st_conta] [varchar](30) NULL,
	[id_barbearia] [int] NOT NULL,
	[id_compra] [int] NULL,
 CONSTRAINT [PK_CONTA_PAGAR] PRIMARY KEY CLUSTERED 
(
	[id_conta_pagar] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[CONTA_RECEBER]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CONTA_RECEBER](
	[id_conta_receber] [int] IDENTITY(1,1) NOT NULL,
	[descricao] [nvarchar](500) NULL,
	[nr_parcela] [int] NULL,
	[valor_devido] [decimal](14, 2) NULL,
	[dt_vencimento] [datetime2](0) NULL,
	[st_conta] [varchar](30) NULL,
	[id_atendimento] [int] NULL,
	[id_venda] [int] NULL,
 CONSTRAINT [PK_CONTA_RECEBER] PRIMARY KEY CLUSTERED 
(
	[id_conta_receber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[CORTESIA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CORTESIA](
	[id_cortesia] [int] IDENTITY(1,1) NOT NULL,
	[dt_concessao] [datetime2](0) NULL,
	[motivo] [nvarchar](500) NULL,
	[st_cortesia] [varchar](30) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_cliente] [int] NOT NULL,
	[id_regra_beneficio] [int] NOT NULL,
	[id_atendimento] [int] NULL,
 CONSTRAINT [PK_CORTESIA] PRIMARY KEY CLUSTERED 
(
	[id_cortesia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[CREDITO_CLIENTE]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CREDITO_CLIENTE](
	[id_credito] [int] IDENTITY(1,1) NOT NULL,
	[dt_concessao] [datetime2](0) NULL,
	[valor_concedido] [decimal](14, 2) NULL,
	[motivo] [nvarchar](500) NULL,
	[st_credito] [varchar](30) NULL,
	[id_atendimento] [int] NOT NULL,
	[id_cliente] [int] NOT NULL,
 CONSTRAINT [PK_CREDITO_CLIENTE] PRIMARY KEY CLUSTERED 
(
	[id_credito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[DEVOLUCAO_RECEBIMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DEVOLUCAO_RECEBIMENTO](
	[id_devolucao] [int] IDENTITY(1,1) NOT NULL,
	[dt_devolucao] [datetime2](0) NULL,
	[valor_devolvido] [decimal](14, 2) NULL,
	[forma_devolucao] [nvarchar](120) NULL,
	[motivo] [nvarchar](500) NULL,
	[referencia_transacao] [varchar](120) NULL,
	[st_devolucao] [varchar](30) NULL,
	[id_recebimento] [int] NOT NULL,
 CONSTRAINT [PK_DEVOLUCAO_RECEBIMENTO] PRIMARY KEY CLUSTERED 
(
	[id_devolucao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[FORNECEDOR]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FORNECEDOR](
	[id_fornecedor] [int] IDENTITY(1,1) NOT NULL,
	[nm_fornecedor] [nvarchar](120) NULL,
	[telefone] [varchar](20) NULL,
	[email] [varchar](254) NULL,
	[cidade] [nvarchar](160) NULL,
	[st_fornecedor] [varchar](30) NULL,
 CONSTRAINT [PK_FORNECEDOR] PRIMARY KEY CLUSTERED 
(
	[id_fornecedor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[FUNCIONARIO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FUNCIONARIO](
	[id_usuario] [int] NOT NULL,
 CONSTRAINT [PK_FUNCIONARIO] PRIMARY KEY CLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[GESTAO_BARBEARIA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GESTAO_BARBEARIA](
	[id_gestao] [int] IDENTITY(1,1) NOT NULL,
	[tipo_gestao] [nvarchar](160) NULL,
	[dt_inicio] [datetime2](0) NULL,
	[dt_fim] [datetime2](0) NULL,
	[st_gestao] [varchar](30) NULL,
	[id_usuario] [int] NOT NULL,
	[id_barbearia] [int] NOT NULL,
 CONSTRAINT [PK_GESTAO_BARBEARIA] PRIMARY KEY CLUSTERED 
(
	[id_gestao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ITEM_AGENDAMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITEM_AGENDAMENTO](
	[id_item_agendamento] [int] IDENTITY(1,1) NOT NULL,
	[ordem_execucao] [int] NULL,
	[preco_aplicado] [decimal](14, 2) NULL,
	[duracao_aplicada_min] [int] NULL,
	[percentual_desconto_aplicado] [decimal](5, 2) NULL,
	[id_combo] [int] NULL,
	[id_preco_cliente] [int] NULL,
	[id_oferta] [int] NOT NULL,
	[id_agendamento] [int] NOT NULL,
 CONSTRAINT [PK_ITEM_AGENDAMENTO] PRIMARY KEY CLUSTERED 
(
	[id_item_agendamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ITEM_COMBO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITEM_COMBO](
	[id_item_combo] [int] IDENTITY(1,1) NOT NULL,
	[id_servico] [int] NOT NULL,
	[id_combo] [int] NOT NULL,
 CONSTRAINT [PK_ITEM_COMBO] PRIMARY KEY CLUSTERED 
(
	[id_item_combo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ITEM_COMPRA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITEM_COMPRA](
	[id_item_compra] [int] IDENTITY(1,1) NOT NULL,
	[quantidade] [decimal](14, 3) NULL,
	[valor_unitario] [decimal](14, 2) NULL,
	[id_produto] [int] NOT NULL,
	[id_compra] [int] NOT NULL,
 CONSTRAINT [PK_ITEM_COMPRA] PRIMARY KEY CLUSTERED 
(
	[id_item_compra] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[ITEM_VENDA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ITEM_VENDA](
	[id_item_venda] [int] IDENTITY(1,1) NOT NULL,
	[quantidade] [decimal](14, 3) NULL,
	[preco_unitario_aplicado] [decimal](14, 2) NULL,
	[id_produto] [int] NOT NULL,
	[id_venda] [int] NOT NULL,
 CONSTRAINT [PK_ITEM_VENDA] PRIMARY KEY CLUSTERED 
(
	[id_item_venda] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[MOVIMENTACAO_ESTOQUE]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MOVIMENTACAO_ESTOQUE](
	[id_movimentacao] [int] IDENTITY(1,1) NOT NULL,
	[dt_movimentacao] [datetime2](0) NULL,
	[tipo_movimentacao] [varchar](30) NULL,
	[quantidade] [decimal](14, 3) NULL,
	[custo_unitario_aplicado] [decimal](14, 2) NULL,
	[motivo] [nvarchar](500) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_produto] [int] NOT NULL,
	[id_alocacao] [int] NOT NULL,
	[id_item_compra] [int] NULL,
	[id_item_venda] [int] NULL,
 CONSTRAINT [PK_MOVIMENTACAO_ESTOQUE] PRIMARY KEY CLUSTERED 
(
	[id_movimentacao] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[OFERTA_SERVICO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OFERTA_SERVICO](
	[id_oferta] [int] IDENTITY(1,1) NOT NULL,
	[preco] [decimal](14, 2) NULL,
	[duracao_minutos] [int] NULL,
	[st_oferta] [varchar](30) NULL,
	[id_barbearia] [int] NOT NULL,
	[id_servico] [int] NOT NULL,
 CONSTRAINT [PK_OFERTA_SERVICO] PRIMARY KEY CLUSTERED 
(
	[id_oferta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[PAGAMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PAGAMENTO](
	[id_pagamento] [int] IDENTITY(1,1) NOT NULL,
	[dt_pagamento] [datetime2](0) NULL,
	[valor_pago] [decimal](14, 2) NULL,
	[forma_pagamento] [nvarchar](120) NULL,
	[referencia_transacao] [varchar](120) NULL,
	[st_pagamento] [varchar](30) NULL,
	[id_conta_pagar] [int] NOT NULL,
 CONSTRAINT [PK_PAGAMENTO] PRIMARY KEY CLUSTERED 
(
	[id_pagamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[PRECO_CLIENTE]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PRECO_CLIENTE](
	[id_preco_cliente] [int] IDENTITY(1,1) NOT NULL,
	[valor_acordado] [decimal](14, 2) NULL,
	[dt_inicio] [datetime2](0) NULL,
	[dt_fim] [datetime2](0) NULL,
	[criterio] [nvarchar](500) NULL,
	[referencia_reajuste] [nvarchar](500) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_cliente] [int] NOT NULL,
	[id_oferta] [int] NOT NULL,
 CONSTRAINT [PK_PRECO_CLIENTE] PRIMARY KEY CLUSTERED 
(
	[id_preco_cliente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[PRODUTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PRODUTO](
	[id_produto] [int] IDENTITY(1,1) NOT NULL,
	[nm_produto] [nvarchar](120) NULL,
	[tipo_produto] [nvarchar](160) NULL,
	[unidade_medida] [varchar](30) NULL,
	[estoque_minimo_padrao] [int] NULL,
	[st_produto] [varchar](30) NULL,
 CONSTRAINT [PK_PRODUTO] PRIMARY KEY CLUSTERED 
(
	[id_produto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[RECEBIMENTO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RECEBIMENTO](
	[id_recebimento] [int] IDENTITY(1,1) NOT NULL,
	[dt_recebimento] [datetime2](0) NULL,
	[valor_recebido] [decimal](14, 2) NULL,
	[forma_pagamento] [nvarchar](120) NULL,
	[referencia_transacao] [varchar](120) NULL,
	[st_recebimento] [varchar](30) NULL,
	[valor_taxa] [decimal](14, 2) NULL,
	[tipo_recebimento] [varchar](30) NULL,
	[id_conta_receber] [int] NOT NULL,
 CONSTRAINT [PK_RECEBIMENTO] PRIMARY KEY CLUSTERED 
(
	[id_recebimento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[REGRA_BENEFICIO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[REGRA_BENEFICIO](
	[id_regra_beneficio] [int] IDENTITY(1,1) NOT NULL,
	[nm_regra] [nvarchar](120) NULL,
	[tipo_regra] [varchar](30) NULL,
	[qtd_cortes_exigida] [int] NULL,
	[criterio_elegibilidade] [nvarchar](500) NULL,
	[dt_inicio] [datetime2](0) NULL,
	[dt_fim] [datetime2](0) NULL,
	[st_regra] [varchar](30) NULL,
	[id_barbearia] [int] NOT NULL,
 CONSTRAINT [PK_REGRA_BENEFICIO] PRIMARY KEY CLUSTERED 
(
	[id_regra_beneficio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[RESGATA_CORTESIA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RESGATA_CORTESIA](
	[id_cortesia] [int] NOT NULL,
	[id_item_agendamento] [int] NOT NULL,
 CONSTRAINT [PK_RESGATA_CORTESIA] PRIMARY KEY CLUSTERED 
(
	[id_cortesia] ASC,
	[id_item_agendamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[SERVICO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SERVICO](
	[id_servico] [int] IDENTITY(1,1) NOT NULL,
	[nm_servico] [nvarchar](120) NULL,
	[categoria_servico] [varchar](30) NULL,
 CONSTRAINT [PK_SERVICO] PRIMARY KEY CLUSTERED 
(
	[id_servico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[SERVICO_BENEFICIO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SERVICO_BENEFICIO](
	[id_servico_beneficio] [int] IDENTITY(1,1) NOT NULL,
	[id_servico] [int] NOT NULL,
	[id_regra_beneficio] [int] NOT NULL,
 CONSTRAINT [PK_SERVICO_BENEFICIO] PRIMARY KEY CLUSTERED 
(
	[id_servico_beneficio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[USUARIO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[USUARIO](
	[id_usuario] [int] IDENTITY(1,1) NOT NULL,
	[nm_usuario] [nvarchar](120) NULL,
	[email_login] [varchar](254) NULL,
	[senha_hash] [varchar](255) NULL,
	[telefone] [varchar](20) NULL,
	[dt_cadastro] [datetime2](0) NULL,
	[st_usuario] [varchar](30) NULL,
 CONSTRAINT [PK_USUARIO] PRIMARY KEY CLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[UTILIZACAO_CREDITO]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UTILIZACAO_CREDITO](
	[id_utilizacao_credito] [int] IDENTITY(1,1) NOT NULL,
	[dt_utilizacao] [datetime2](0) NULL,
	[valor_utilizado] [decimal](14, 2) NULL,
	[st_utilizacao] [varchar](30) NULL,
	[id_credito] [int] NOT NULL,
	[id_conta_receber] [int] NOT NULL,
 CONSTRAINT [PK_UTILIZACAO_CREDITO] PRIMARY KEY CLUSTERED 
(
	[id_utilizacao_credito] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto:  Table [dbo].[VENDA]    Data do Script: 01/11/2026 15:08:23 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VENDA](
	[id_venda] [int] IDENTITY(1,1) NOT NULL,
	[dt_venda] [datetime2](0) NULL,
	[st_venda] [varchar](30) NULL,
	[observacao] [nvarchar](500) NULL,
	[id_barbearia] [int] NOT NULL,
	[id_cliente] [int] NULL,
 CONSTRAINT [PK_VENDA] PRIMARY KEY CLUSTERED 
(
	[id_venda] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[AGENDAMENTO] ON 

INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (1, CAST(N'2026-10-25T10:00:00.0000000' AS DateTime2), N'CONCLUIDO', 3, 1)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (2, CAST(N'2026-10-26T15:00:00.0000000' AS DateTime2), N'CONCLUIDO', 4, 2)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (3, CAST(N'2026-10-27T09:00:00.0000000' AS DateTime2), N'CONCLUIDO', 9, 1)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (4, CAST(N'2026-10-27T11:00:00.0000000' AS DateTime2), N'CONCLUIDO', 10, 3)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (5, CAST(N'2026-10-28T14:00:00.0000000' AS DateTime2), N'CONCLUIDO', 11, 4)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (6, CAST(N'2026-10-29T16:30:00.0000000' AS DateTime2), N'CONCLUIDO', 12, 5)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (7, CAST(N'2026-10-30T18:00:00.0000000' AS DateTime2), N'CONCLUIDO', 13, 2)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (8, CAST(N'2026-11-05T10:00:00.0000000' AS DateTime2), N'AGENDADO', 14, 6)
INSERT [dbo].[AGENDAMENTO] ([id_agendamento], [dt_hora_inicio], [st_agendamento], [id_cliente], [id_alocacao]) VALUES (9, CAST(N'2026-10-31T17:00:00.0000000' AS DateTime2), N'CANCELADO', 9, 1)
SET IDENTITY_INSERT [dbo].[AGENDAMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[ALOCACAO] ON 

INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (1, N'Barbeiro Master', CAST(N'2026-01-10T08:30:00.0000000' AS DateTime2), NULL, N'ATIVA', 1, 1)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (2, N'Barbeiro Sênior', CAST(N'2026-01-12T09:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 1, 2)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (3, N'Barbeiro Master', CAST(N'2026-02-15T09:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 2, 5)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (4, N'Barbeiro Sênior', CAST(N'2026-03-02T10:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 2, 6)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (5, N'Especialista em Fade e Barba', CAST(N'2026-04-10T11:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 3, 7)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (6, N'Barbeiro Pleno', CAST(N'2026-05-20T09:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 4, 8)
INSERT [dbo].[ALOCACAO] ([id_alocacao], [funcao], [dt_inicio], [dt_fim], [st_alocacao], [id_barbearia], [id_funcionario]) VALUES (7, N'Barbeiro Sênior', CAST(N'2026-06-01T09:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 5, 2)
SET IDENTITY_INSERT [dbo].[ALOCACAO] OFF
GO
SET IDENTITY_INSERT [dbo].[ATENDIMENTO] ON 

INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (1, CAST(N'2026-10-25T11:15:00.0000000' AS DateTime2), CAST(102.00 AS Decimal(14, 2)), N'Atendimento Combo Cabelo + Barba finalizado.', 1, 1)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (2, CAST(N'2026-10-26T15:45:00.0000000' AS DateTime2), CAST(0.00 AS Decimal(14, 2)), N'Atendimento pago integralmente via resgate de cortesia.', 2, 2)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (3, CAST(N'2026-10-27T10:25:00.0000000' AS DateTime2), CAST(128.00 AS Decimal(14, 2)), N'Degradê com preço especial de convénio + Pigmentação de barba.', 3, 1)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (4, CAST(N'2026-10-27T12:15:00.0000000' AS DateTime2), CAST(123.25 AS Decimal(14, 2)), N'Combo Executivo Jardins realizado sem intercorrências.', 4, 3)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (5, CAST(N'2026-10-28T14:45:00.0000000' AS DateTime2), CAST(50.00 AS Decimal(14, 2)), N'Sobrancelha gratuita por cortesia + Barba preço acordado.', 5, 4)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (6, CAST(N'2026-10-29T17:45:00.0000000' AS DateTime2), CAST(118.90 AS Decimal(14, 2)), N'Combo Renovação Moema concluído.', 6, 5)
INSERT [dbo].[ATENDIMENTO] ([id_atendimento], [dt_atendimento], [valor_total_cobrado], [observacao], [id_agendamento], [id_alocacao]) VALUES (7, CAST(N'2026-10-30T18:45:00.0000000' AS DateTime2), CAST(0.00 AS Decimal(14, 2)), N'Atendimento de aniversário 100% isento via cortesia.', 7, 2)
SET IDENTITY_INSERT [dbo].[ATENDIMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[BARBEARIA] ON 

INSERT [dbo].[BARBEARIA] ([id_barbearia], [nm_barbearia], [tipo_pessoa], [documento], [telefone], [email], [endereco], [dt_cadastro], [st_barbearia]) VALUES (1, N'Estúdio XXI - Matriz Centro', N'PJ', N'12345678000190', N'11999990001', N'matriz@estudioxxi.com.br', N'Av. Paulista, 1000 - São Paulo/SP', CAST(N'2026-01-10T08:00:00.0000000' AS DateTime2), N'ATIVA')
INSERT [dbo].[BARBEARIA] ([id_barbearia], [nm_barbearia], [tipo_pessoa], [documento], [telefone], [email], [endereco], [dt_cadastro], [st_barbearia]) VALUES (2, N'Estúdio XXI - Unidade Jardins', N'PJ', N'98765432000110', N'11999990002', N'jardins@estudioxxi.com.br', N'Rua Oscar Freire, 500 - São Paulo/SP', CAST(N'2026-02-15T09:00:00.0000000' AS DateTime2), N'ATIVA')
INSERT [dbo].[BARBEARIA] ([id_barbearia], [nm_barbearia], [tipo_pessoa], [documento], [telefone], [email], [endereco], [dt_cadastro], [st_barbearia]) VALUES (3, N'Estúdio XXI - Unidade Moema', N'PJ', N'11222333000144', N'11999990003', N'moema@estudioxxi.com.br', N'Av. Ibirapuera, 2100 - São Paulo/SP', CAST(N'2026-03-01T09:00:00.0000000' AS DateTime2), N'ATIVA')
INSERT [dbo].[BARBEARIA] ([id_barbearia], [nm_barbearia], [tipo_pessoa], [documento], [telefone], [email], [endereco], [dt_cadastro], [st_barbearia]) VALUES (4, N'Estúdio XXI - Unidade Pinheiros', N'PJ', N'22333444000155', N'11999990004', N'pinheiros@estudioxxi.com.br', N'Rua dos Pinheiros, 850 - São Paulo/SP', CAST(N'2026-04-10T10:00:00.0000000' AS DateTime2), N'ATIVA')
INSERT [dbo].[BARBEARIA] ([id_barbearia], [nm_barbearia], [tipo_pessoa], [documento], [telefone], [email], [endereco], [dt_cadastro], [st_barbearia]) VALUES (5, N'Estúdio XXI - Unidade Vila Olímpia', N'PJ', N'33444555000166', N'11999990005', N'vilaolimpia@estudioxxi.com.br', N'Rua Funchal, 400 - São Paulo/SP', CAST(N'2026-05-20T08:30:00.0000000' AS DateTime2), N'ATIVA')
SET IDENTITY_INSERT [dbo].[BARBEARIA] OFF
GO
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (3)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (4)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (9)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (10)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (11)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (12)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (13)
INSERT [dbo].[CLIENTE] ([id_usuario]) VALUES (14)
GO
SET IDENTITY_INSERT [dbo].[COMBO] ON 

INSERT [dbo].[COMBO] ([id_combo], [nm_combo], [percentual_desconto], [dt_inicio], [dt_fim], [st_combo], [id_barbearia]) VALUES (1, N'Combo Cabelo + Barba (15% OFF)', CAST(15.00 AS Decimal(5, 2)), CAST(N'2026-01-10T00:00:00.0000000' AS DateTime2), NULL, N'ATIVO', 1)
INSERT [dbo].[COMBO] ([id_combo], [nm_combo], [percentual_desconto], [dt_inicio], [dt_fim], [st_combo], [id_barbearia]) VALUES (2, N'Combo VIP Matriz (Degradê + Barba + Sobrancelha)', CAST(20.00 AS Decimal(5, 2)), CAST(N'2026-02-01T00:00:00.0000000' AS DateTime2), NULL, N'ATIVO', 1)
INSERT [dbo].[COMBO] ([id_combo], [nm_combo], [percentual_desconto], [dt_inicio], [dt_fim], [st_combo], [id_barbearia]) VALUES (3, N'Combo Executivo Jardins (Corte + Barba)', CAST(15.00 AS Decimal(5, 2)), CAST(N'2026-02-15T00:00:00.0000000' AS DateTime2), NULL, N'ATIVO', 2)
INSERT [dbo].[COMBO] ([id_combo], [nm_combo], [percentual_desconto], [dt_inicio], [dt_fim], [st_combo], [id_barbearia]) VALUES (4, N'Combo Renovação Moema (Degradê + Hidratação)', CAST(18.00 AS Decimal(5, 2)), CAST(N'2026-03-01T00:00:00.0000000' AS DateTime2), NULL, N'ATIVO', 3)
SET IDENTITY_INSERT [dbo].[COMBO] OFF
GO
SET IDENTITY_INSERT [dbo].[COMPRA] ON 

INSERT [dbo].[COMPRA] ([id_compra], [dt_compra], [st_compra], [observacao], [id_barbearia], [id_fornecedor]) VALUES (1, CAST(N'2026-10-05T10:00:00.0000000' AS DateTime2), N'RECEBIDA', N'Reposição mensal de pomadas e óleos', 1, 1)
INSERT [dbo].[COMPRA] ([id_compra], [dt_compra], [st_compra], [observacao], [id_barbearia], [id_fornecedor]) VALUES (2, CAST(N'2026-10-10T11:00:00.0000000' AS DateTime2), N'RECEBIDA', N'Abastecimento trimestral de cosméticos - Unidade Jardins', 2, 2)
INSERT [dbo].[COMPRA] ([id_compra], [dt_compra], [st_compra], [observacao], [id_barbearia], [id_fornecedor]) VALUES (3, CAST(N'2026-10-12T15:30:00.0000000' AS DateTime2), N'RECEBIDA', N'Compra de descartáveis e lâminas - Matriz', 1, 3)
INSERT [dbo].[COMPRA] ([id_compra], [dt_compra], [st_compra], [observacao], [id_barbearia], [id_fornecedor]) VALUES (4, CAST(N'2026-10-18T09:45:00.0000000' AS DateTime2), N'RECEBIDA', N'Lote de loções tónicas para Unidade Moema', 3, 4)
INSERT [dbo].[COMPRA] ([id_compra], [dt_compra], [st_compra], [observacao], [id_barbearia], [id_fornecedor]) VALUES (5, CAST(N'2026-10-22T16:00:00.0000000' AS DateTime2), N'RECEBIDA', N'Compra emergencial direta sem fornecedor cadastrado', 4, NULL)
SET IDENTITY_INSERT [dbo].[COMPRA] OFF
GO
SET IDENTITY_INSERT [dbo].[CONTA_PAGAR] ON 

INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (1, N'Fatura Fornecedor BarberPro - Parcela Única', N'Estoque e Insumos', 1, CAST(770.00 AS Decimal(14, 2)), CAST(N'2026-10-15T23:59:59.0000000' AS DateTime2), N'PAGA', 1, 1)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (2, N'Conta de Energia Elétrica - Outubro/2026', N'Despesa Fixa', 1, CAST(450.00 AS Decimal(14, 2)), CAST(N'2026-10-20T23:59:59.0000000' AS DateTime2), N'PAGA', 1, NULL)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (3, N'Fatura MenCare Cosméticos - Parcela 1/2', N'Estoque e Insumos', 1, CAST(820.00 AS Decimal(14, 2)), CAST(N'2026-10-25T23:59:59.0000000' AS DateTime2), N'PAGA', 2, 2)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (4, N'Fatura MenCare Cosméticos - Parcela 2/2', N'Estoque e Insumos', 2, CAST(820.00 AS Decimal(14, 2)), CAST(N'2026-11-25T23:59:59.0000000' AS DateTime2), N'ABERTA', 2, 2)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (5, N'Fatura Império das Lâminas - Parcela Única', N'Estoque e Insumos', 1, CAST(1245.00 AS Decimal(14, 2)), CAST(N'2026-10-22T23:59:59.0000000' AS DateTime2), N'PAGA', 1, 3)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (6, N'Fatura Química & Estilo - Parcela Única', N'Estoque e Insumos', 1, CAST(560.00 AS Decimal(14, 2)), CAST(N'2026-10-28T23:59:59.0000000' AS DateTime2), N'PAGA', 3, 4)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (7, N'Aluguer de Imóvel Comercial - Matriz Outubro/2026', N'Despesa Fixa Predial', 1, CAST(4500.00 AS Decimal(14, 2)), CAST(N'2026-10-10T23:59:59.0000000' AS DateTime2), N'PAGA', 1, NULL)
INSERT [dbo].[CONTA_PAGAR] ([id_conta_pagar], [descricao], [categoria], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_barbearia], [id_compra]) VALUES (8, N'Link Dedicado de Internet Fibra - Jardins', N'Telecomunicações', 1, CAST(220.00 AS Decimal(14, 2)), CAST(N'2026-10-15T23:59:59.0000000' AS DateTime2), N'PAGA', 2, NULL)
SET IDENTITY_INSERT [dbo].[CONTA_PAGAR] OFF
GO
SET IDENTITY_INSERT [dbo].[CONTA_RECEBER] ON 

INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (1, N'Recebimento Atendimento #1 (Combo)', 1, CAST(102.00 AS Decimal(14, 2)), CAST(N'2026-10-25T23:59:59.0000000' AS DateTime2), N'QUITADA', 1, NULL)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (2, N'Recebimento Venda Produtos #1', 1, CAST(95.00 AS Decimal(14, 2)), CAST(N'2026-10-25T23:59:59.0000000' AS DateTime2), N'QUITADA', NULL, 1)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (3, N'Recebimento Atendimento #3 (Degradê + Pigmentação)', 1, CAST(128.00 AS Decimal(14, 2)), CAST(N'2026-10-27T23:59:59.0000000' AS DateTime2), N'QUITADA', 3, NULL)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (4, N'Recebimento Atendimento #4 (Combo Executivo Jardins)', 1, CAST(123.25 AS Decimal(14, 2)), CAST(N'2026-10-27T23:59:59.0000000' AS DateTime2), N'QUITADA', 4, NULL)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (5, N'Recebimento Atendimento #5 (Barba VIP)', 1, CAST(50.00 AS Decimal(14, 2)), CAST(N'2026-10-28T23:59:59.0000000' AS DateTime2), N'QUITADA', 5, NULL)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (6, N'Recebimento Atendimento #6 (Combo Renovação Moema)', 1, CAST(118.90 AS Decimal(14, 2)), CAST(N'2026-10-29T23:59:59.0000000' AS DateTime2), N'QUITADA', 6, NULL)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (7, N'Recebimento Venda #2 (Kit Pós-Barba)', 1, CAST(88.00 AS Decimal(14, 2)), CAST(N'2026-10-27T23:59:59.0000000' AS DateTime2), N'QUITADA', NULL, 2)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (8, N'Recebimento Venda #3 (Shampoos + Cera)', 1, CAST(142.00 AS Decimal(14, 2)), CAST(N'2026-10-27T23:59:59.0000000' AS DateTime2), N'QUITADA', NULL, 3)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (9, N'Recebimento Venda #4 (Loção Tónica)', 1, CAST(62.00 AS Decimal(14, 2)), CAST(N'2026-10-29T23:59:59.0000000' AS DateTime2), N'QUITADA', NULL, 4)
INSERT [dbo].[CONTA_RECEBER] ([id_conta_receber], [descricao], [nr_parcela], [valor_devido], [dt_vencimento], [st_conta], [id_atendimento], [id_venda]) VALUES (10, N'Recebimento Venda #5 (Pomadas Balcão)', 1, CAST(110.00 AS Decimal(14, 2)), CAST(N'2026-10-30T23:59:59.0000000' AS DateTime2), N'QUITADA', NULL, 5)
SET IDENTITY_INSERT [dbo].[CONTA_RECEBER] OFF
GO
SET IDENTITY_INSERT [dbo].[CORTESIA] ON 

INSERT [dbo].[CORTESIA] ([id_cortesia], [dt_concessao], [motivo], [st_cortesia], [observacao], [id_cliente], [id_regra_beneficio], [id_atendimento]) VALUES (1, CAST(N'2026-10-20T18:00:00.0000000' AS DateTime2), N'Completou 10 cortes no programa de fidelidade', N'RESGATADA', N'Utilizada no agendamento 2', 4, 1, 1)
INSERT [dbo].[CORTESIA] ([id_cortesia], [dt_concessao], [motivo], [st_cortesia], [observacao], [id_cliente], [id_regra_beneficio], [id_atendimento]) VALUES (2, CAST(N'2026-10-25T09:00:00.0000000' AS DateTime2), N'Benefício do mês de aniversário', N'RESGATADA', N'Utilizada na sobrancelha do Agendamento #5', 11, 2, NULL)
INSERT [dbo].[CORTESIA] ([id_cortesia], [dt_concessao], [motivo], [st_cortesia], [observacao], [id_cliente], [id_regra_beneficio], [id_atendimento]) VALUES (3, CAST(N'2026-10-28T10:00:00.0000000' AS DateTime2), N'Benefício do mês de aniversário', N'RESGATADA', N'Utilizada no corte do Agendamento #7', 13, 2, 3)
INSERT [dbo].[CORTESIA] ([id_cortesia], [dt_concessao], [motivo], [st_cortesia], [observacao], [id_cliente], [id_regra_beneficio], [id_atendimento]) VALUES (4, CAST(N'2026-10-27T12:20:00.0000000' AS DateTime2), N'Atingiu 10 cortes acumulados na unidade Jardins', N'DISPONIVEL', N'Aguardando agendamento futuro para resgate', 10, 3, 4)
INSERT [dbo].[CORTESIA] ([id_cortesia], [dt_concessao], [motivo], [st_cortesia], [observacao], [id_cliente], [id_regra_beneficio], [id_atendimento]) VALUES (5, CAST(N'2026-10-29T18:00:00.0000000' AS DateTime2), N'Indicação confirmada de novo cliente em Moema', N'DISPONIVEL', N'Crédito de serviço disponível para próximo mês', 12, 4, 6)
SET IDENTITY_INSERT [dbo].[CORTESIA] OFF
GO
SET IDENTITY_INSERT [dbo].[CREDITO_CLIENTE] ON 

INSERT [dbo].[CREDITO_CLIENTE] ([id_credito], [dt_concessao], [valor_concedido], [motivo], [st_credito], [id_atendimento], [id_cliente]) VALUES (1, CAST(N'2026-10-25T11:18:00.0000000' AS DateTime2), CAST(15.00 AS Decimal(14, 2)), N'Bónus de campanha promocional de aniversário', N'UTILIZADO', 1, 3)
INSERT [dbo].[CREDITO_CLIENTE] ([id_credito], [dt_concessao], [valor_concedido], [motivo], [st_credito], [id_atendimento], [id_cliente]) VALUES (2, CAST(N'2026-10-27T10:27:00.0000000' AS DateTime2), CAST(20.00 AS Decimal(14, 2)), N'Voucher promocional na compra do pacote Degradê + Pigmentação', N'UTILIZADO', 3, 9)
INSERT [dbo].[CREDITO_CLIENTE] ([id_credito], [dt_concessao], [valor_concedido], [motivo], [st_credito], [id_atendimento], [id_cliente]) VALUES (3, CAST(N'2026-10-29T17:48:00.0000000' AS DateTime2), CAST(30.00 AS Decimal(14, 2)), N'Crédito de cortesia comercial por atraso de 15 min na agenda', N'UTILIZADO', 6, 12)
INSERT [dbo].[CREDITO_CLIENTE] ([id_credito], [dt_concessao], [valor_concedido], [motivo], [st_credito], [id_atendimento], [id_cliente]) VALUES (4, CAST(N'2026-10-27T12:18:00.0000000' AS DateTime2), CAST(25.00 AS Decimal(14, 2)), N'Bónus fidelidade para futura compra de produtos nos Jardins', N'DISPONIVEL', 4, 10)
SET IDENTITY_INSERT [dbo].[CREDITO_CLIENTE] OFF
GO
SET IDENTITY_INSERT [dbo].[DEVOLUCAO_RECEBIMENTO] ON 

INSERT [dbo].[DEVOLUCAO_RECEBIMENTO] ([id_devolucao], [dt_devolucao], [valor_devolvido], [forma_devolucao], [motivo], [referencia_transacao], [st_devolucao], [id_recebimento]) VALUES (1, CAST(N'2026-10-25T11:30:00.0000000' AS DateTime2), CAST(20.00 AS Decimal(14, 2)), N'PIX', N'Devolução de cobrança em duplicidade', N'PIX-DEV-999', N'CONCLUIDA', 2)
INSERT [dbo].[DEVOLUCAO_RECEBIMENTO] ([id_devolucao], [dt_devolucao], [valor_devolvido], [forma_devolucao], [motivo], [referencia_transacao], [st_devolucao], [id_recebimento]) VALUES (2, CAST(N'2026-10-28T14:55:00.0000000' AS DateTime2), CAST(50.00 AS Decimal(14, 2)), N'PIX', N'Estorno de cobrança duplicada na máquina de cartão', N'PIX-DEV-900204', N'CONCLUIDA', 7)
INSERT [dbo].[DEVOLUCAO_RECEBIMENTO] ([id_devolucao], [dt_devolucao], [valor_devolvido], [forma_devolucao], [motivo], [referencia_transacao], [st_devolucao], [id_recebimento]) VALUES (3, CAST(N'2026-10-27T12:25:00.0000000' AS DateTime2), CAST(15.00 AS Decimal(14, 2)), N'Dinheiro', N'Devolução de troco cobrado a maior na receção', N'CAIXA-DEV-900208', N'CONCLUIDA', 11)
SET IDENTITY_INSERT [dbo].[DEVOLUCAO_RECEBIMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[FORNECEDOR] ON 

INSERT [dbo].[FORNECEDOR] ([id_fornecedor], [nm_fornecedor], [telefone], [email], [cidade], [st_fornecedor]) VALUES (1, N'Distribuidora BarberPro Brasil', N'1133334444', N'vendas@barberpro.com.br', N'São Paulo', N'ATIVO')
INSERT [dbo].[FORNECEDOR] ([id_fornecedor], [nm_fornecedor], [telefone], [email], [cidade], [st_fornecedor]) VALUES (2, N'Cosméticos MenCare Ltda', N'1133335555', N'contato@mencare.com.br', N'Campinas', N'ATIVO')
INSERT [dbo].[FORNECEDOR] ([id_fornecedor], [nm_fornecedor], [telefone], [email], [cidade], [st_fornecedor]) VALUES (3, N'Império das Lâminas Importadora', N'1133336666', N'comercial@imperiodaslaminas.com.br', N'Guarulhos', N'ATIVO')
INSERT [dbo].[FORNECEDOR] ([id_fornecedor], [nm_fornecedor], [telefone], [email], [cidade], [st_fornecedor]) VALUES (4, N'Química & Estilo Cosméticos Profissionais', N'1133337777', N'pedidos@quimicaestilo.com.br', N'São Bernardo do Campo', N'ATIVO')
INSERT [dbo].[FORNECEDOR] ([id_fornecedor], [nm_fornecedor], [telefone], [email], [cidade], [st_fornecedor]) VALUES (5, N'Móveis & Equipamentos Royal Barber', N'1133338888', N'sac@royalbarber.com.br', N'São Paulo', N'INATIVO')
SET IDENTITY_INSERT [dbo].[FORNECEDOR] OFF
GO
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (1)
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (2)
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (5)
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (6)
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (7)
INSERT [dbo].[FUNCIONARIO] ([id_usuario]) VALUES (8)
GO
SET IDENTITY_INSERT [dbo].[GESTAO_BARBEARIA] ON 

INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (1, N'Administrador Geral', CAST(N'2026-01-10T08:30:00.0000000' AS DateTime2), NULL, N'ATIVA', 1, 1)
INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (2, N'Gerente de Unidade', CAST(N'2026-02-15T09:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 1, 2)
INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (3, N'Gerente de Unidade', CAST(N'2026-03-01T09:30:00.0000000' AS DateTime2), NULL, N'ATIVA', 5, 3)
INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (4, N'Gerente Regional', CAST(N'2026-04-10T10:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 5, 4)
INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (5, N'Administrador Geral', CAST(N'2026-05-20T08:30:00.0000000' AS DateTime2), NULL, N'ATIVA', 1, 5)
INSERT [dbo].[GESTAO_BARBEARIA] ([id_gestao], [tipo_gestao], [dt_inicio], [dt_fim], [st_gestao], [id_usuario], [id_barbearia]) VALUES (6, N'Subgerente Operacional', CAST(N'2026-03-15T09:00:00.0000000' AS DateTime2), CAST(N'2026-09-30T18:00:00.0000000' AS DateTime2), N'ENCERRADA', 6, 2)
SET IDENTITY_INSERT [dbo].[GESTAO_BARBEARIA] OFF
GO
SET IDENTITY_INSERT [dbo].[ITEM_AGENDAMENTO] ON 

INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (1, 1, CAST(59.50 AS Decimal(14, 2)), 45, CAST(15.00 AS Decimal(5, 2)), 1, NULL, 1, 1)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (2, 2, CAST(42.50 AS Decimal(14, 2)), 30, CAST(15.00 AS Decimal(5, 2)), 1, NULL, 2, 1)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (3, 1, CAST(0.00 AS Decimal(14, 2)), 45, CAST(100.00 AS Decimal(5, 2)), NULL, NULL, 1, 2)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (4, 1, CAST(68.00 AS Decimal(14, 2)), 50, CAST(15.00 AS Decimal(5, 2)), NULL, 2, 4, 3)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (5, 2, CAST(60.00 AS Decimal(14, 2)), 35, CAST(0.00 AS Decimal(5, 2)), NULL, NULL, 5, 3)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (6, 1, CAST(72.25 AS Decimal(14, 2)), 45, CAST(15.00 AS Decimal(5, 2)), 3, NULL, 6, 4)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (7, 2, CAST(51.00 AS Decimal(14, 2)), 30, CAST(15.00 AS Decimal(5, 2)), 3, NULL, 7, 4)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (8, 1, CAST(0.00 AS Decimal(14, 2)), 15, CAST(100.00 AS Decimal(5, 2)), NULL, NULL, 8, 5)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (9, 2, CAST(50.00 AS Decimal(14, 2)), 30, CAST(16.67 AS Decimal(5, 2)), NULL, 4, 7, 5)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (10, 1, CAST(65.60 AS Decimal(14, 2)), 45, CAST(18.00 AS Decimal(5, 2)), 4, NULL, 9, 6)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (11, 2, CAST(53.30 AS Decimal(14, 2)), 30, CAST(18.00 AS Decimal(5, 2)), 4, NULL, 10, 6)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (12, 1, CAST(0.00 AS Decimal(14, 2)), 45, CAST(100.00 AS Decimal(5, 2)), NULL, NULL, 1, 7)
INSERT [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento], [ordem_execucao], [preco_aplicado], [duracao_aplicada_min], [percentual_desconto_aplicado], [id_combo], [id_preco_cliente], [id_oferta], [id_agendamento]) VALUES (13, 1, CAST(80.00 AS Decimal(14, 2)), 50, CAST(0.00 AS Decimal(5, 2)), NULL, NULL, 4, 8)
SET IDENTITY_INSERT [dbo].[ITEM_AGENDAMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[ITEM_COMBO] ON 

INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (1, 1, 1)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (2, 2, 1)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (4, 2, 2)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (5, 3, 2)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (3, 4, 2)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (6, 1, 3)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (7, 2, 3)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (8, 4, 4)
INSERT [dbo].[ITEM_COMBO] ([id_item_combo], [id_servico], [id_combo]) VALUES (9, 6, 4)
SET IDENTITY_INSERT [dbo].[ITEM_COMBO] OFF
GO
SET IDENTITY_INSERT [dbo].[ITEM_COMPRA] ON 

INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (1, CAST(20.000 AS Decimal(14, 3)), CAST(25.00 AS Decimal(14, 2)), 1, 1)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (2, CAST(15.000 AS Decimal(14, 3)), CAST(18.00 AS Decimal(14, 2)), 2, 1)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (3, CAST(30.000 AS Decimal(14, 3)), CAST(22.00 AS Decimal(14, 2)), 4, 2)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (4, CAST(25.000 AS Decimal(14, 3)), CAST(20.00 AS Decimal(14, 2)), 5, 2)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (5, CAST(20.000 AS Decimal(14, 3)), CAST(24.00 AS Decimal(14, 2)), 6, 2)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (6, CAST(15.000 AS Decimal(14, 3)), CAST(35.00 AS Decimal(14, 2)), 3, 3)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (7, CAST(40.000 AS Decimal(14, 3)), CAST(18.00 AS Decimal(14, 2)), 7, 3)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (8, CAST(20.000 AS Decimal(14, 3)), CAST(28.00 AS Decimal(14, 2)), 8, 4)
INSERT [dbo].[ITEM_COMPRA] ([id_item_compra], [quantidade], [valor_unitario], [id_produto], [id_compra]) VALUES (9, CAST(10.000 AS Decimal(14, 3)), CAST(26.00 AS Decimal(14, 2)), 1, 5)
SET IDENTITY_INSERT [dbo].[ITEM_COMPRA] OFF
GO
SET IDENTITY_INSERT [dbo].[ITEM_VENDA] ON 

INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (1, CAST(1.000 AS Decimal(14, 3)), CAST(55.00 AS Decimal(14, 2)), 1, 1)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (2, CAST(1.000 AS Decimal(14, 3)), CAST(40.00 AS Decimal(14, 2)), 2, 1)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (3, CAST(1.000 AS Decimal(14, 3)), CAST(48.00 AS Decimal(14, 2)), 5, 2)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (4, CAST(1.000 AS Decimal(14, 3)), CAST(40.00 AS Decimal(14, 2)), 2, 2)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (5, CAST(2.000 AS Decimal(14, 3)), CAST(45.00 AS Decimal(14, 2)), 4, 3)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (6, CAST(1.000 AS Decimal(14, 3)), CAST(52.00 AS Decimal(14, 2)), 6, 3)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (7, CAST(1.000 AS Decimal(14, 3)), CAST(62.00 AS Decimal(14, 2)), 8, 4)
INSERT [dbo].[ITEM_VENDA] ([id_item_venda], [quantidade], [preco_unitario_aplicado], [id_produto], [id_venda]) VALUES (8, CAST(2.000 AS Decimal(14, 3)), CAST(55.00 AS Decimal(14, 2)), 1, 5)
SET IDENTITY_INSERT [dbo].[ITEM_VENDA] OFF
GO
SET IDENTITY_INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ON 

INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (1, CAST(N'2026-10-05T10:30:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(20.000 AS Decimal(14, 3)), CAST(25.00 AS Decimal(14, 2)), N'Entrada NF Compra 1', N'Conferido no recebimento', 1, 1, 1, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (2, CAST(N'2026-10-05T10:35:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(15.000 AS Decimal(14, 3)), CAST(18.00 AS Decimal(14, 2)), N'Entrada NF Compra 1', N'Conferido no recebimento', 2, 1, 2, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (3, CAST(N'2026-10-25T11:21:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(1.000 AS Decimal(14, 3)), CAST(25.00 AS Decimal(14, 2)), N'Baixa por Venda 1', N'Entregue ao cliente', 1, 1, NULL, 1)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (4, CAST(N'2026-10-25T11:21:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(1.000 AS Decimal(14, 3)), CAST(18.00 AS Decimal(14, 2)), N'Baixa por Venda 1', N'Entregue ao cliente', 2, 1, NULL, 2)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (5, CAST(N'2026-10-10T11:30:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(30.000 AS Decimal(14, 3)), CAST(22.00 AS Decimal(14, 2)), N'Entrada NF Compra #2', N'Almoxarifado Jardins', 4, 3, 3, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (6, CAST(N'2026-10-10T11:32:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(25.000 AS Decimal(14, 3)), CAST(20.00 AS Decimal(14, 2)), N'Entrada NF Compra #2', N'Almoxarifado Jardins', 5, 3, 4, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (7, CAST(N'2026-10-10T11:35:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(20.000 AS Decimal(14, 3)), CAST(24.00 AS Decimal(14, 2)), N'Entrada NF Compra #2', N'Almoxarifado Jardins', 6, 3, 5, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (8, CAST(N'2026-10-12T16:00:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(15.000 AS Decimal(14, 3)), CAST(35.00 AS Decimal(14, 2)), N'Entrada NF Compra #3', N'Almoxarifado Matriz', 3, 1, 6, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (9, CAST(N'2026-10-18T10:15:00.0000000' AS DateTime2), N'ENTRADA_COMPRA', CAST(20.000 AS Decimal(14, 3)), CAST(28.00 AS Decimal(14, 2)), N'Entrada NF Compra #4', N'Almoxarifado Moema', 8, 5, 8, NULL)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (10, CAST(N'2026-10-27T10:31:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(1.000 AS Decimal(14, 3)), CAST(20.00 AS Decimal(14, 2)), N'Baixa por Venda #2', N'Entregue na receção Matriz', 5, 1, NULL, 3)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (11, CAST(N'2026-10-27T12:21:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(2.000 AS Decimal(14, 3)), CAST(22.00 AS Decimal(14, 2)), N'Baixa por Venda #3', N'Entregue na receção Jardins', 4, 3, NULL, 5)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (12, CAST(N'2026-10-29T17:52:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(1.000 AS Decimal(14, 3)), CAST(28.00 AS Decimal(14, 2)), N'Baixa por Venda #4', N'Entregue na receção Moema', 8, 5, NULL, 7)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (13, CAST(N'2026-10-30T14:12:00.0000000' AS DateTime2), N'SAIDA_VENDA', CAST(2.000 AS Decimal(14, 3)), CAST(25.00 AS Decimal(14, 2)), N'Baixa por Venda #5', N'Venda avulsa balcão', 1, 1, NULL, 8)
INSERT [dbo].[MOVIMENTACAO_ESTOQUE] ([id_movimentacao], [dt_movimentacao], [tipo_movimentacao], [quantidade], [custo_unitario_aplicado], [motivo], [observacao], [id_produto], [id_alocacao], [id_item_compra], [id_item_venda]) VALUES (14, CAST(N'2026-10-31T08:00:00.0000000' AS DateTime2), N'CONSUMO_INTERNO', CAST(2.000 AS Decimal(14, 3)), CAST(35.00 AS Decimal(14, 2)), N'Abastecimento de bancadas de trabalho', N'Movimentação interna sem vínculo de compra/venda', 3, 1, NULL, NULL)
SET IDENTITY_INSERT [dbo].[MOVIMENTACAO_ESTOQUE] OFF
GO
SET IDENTITY_INSERT [dbo].[OFERTA_SERVICO] ON 

INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (1, CAST(70.00 AS Decimal(14, 2)), 45, N'ATIVA', 1, 1)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (2, CAST(50.00 AS Decimal(14, 2)), 30, N'ATIVA', 1, 2)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (3, CAST(25.00 AS Decimal(14, 2)), 15, N'ATIVA', 1, 3)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (4, CAST(80.00 AS Decimal(14, 2)), 50, N'ATIVA', 1, 4)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (5, CAST(60.00 AS Decimal(14, 2)), 35, N'ATIVA', 1, 5)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (6, CAST(85.00 AS Decimal(14, 2)), 45, N'ATIVA', 2, 1)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (7, CAST(60.00 AS Decimal(14, 2)), 30, N'ATIVA', 2, 2)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (8, CAST(30.00 AS Decimal(14, 2)), 15, N'ATIVA', 2, 3)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (9, CAST(80.00 AS Decimal(14, 2)), 45, N'ATIVA', 3, 4)
INSERT [dbo].[OFERTA_SERVICO] ([id_oferta], [preco], [duracao_minutos], [st_oferta], [id_barbearia], [id_servico]) VALUES (10, CAST(65.00 AS Decimal(14, 2)), 30, N'ATIVA', 3, 6)
SET IDENTITY_INSERT [dbo].[OFERTA_SERVICO] OFF
GO
SET IDENTITY_INSERT [dbo].[PAGAMENTO] ON 

INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (1, CAST(N'2026-10-14T14:10:00.0000000' AS DateTime2), CAST(770.00 AS Decimal(14, 2)), N'PIX', N'PIX-PAG-20261014-001', N'CONFIRMADO', 1)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (2, CAST(N'2026-10-19T16:00:00.0000000' AS DateTime2), CAST(450.00 AS Decimal(14, 2)), N'Boleto Bancário', N'BOL-PAG-20261019-002', N'CONFIRMADO', 2)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (3, CAST(N'2026-10-24T10:15:00.0000000' AS DateTime2), CAST(820.00 AS Decimal(14, 2)), N'PIX', N'PIX-PAG-20261024-003', N'CONFIRMADO', 3)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (4, CAST(N'2026-10-21T15:40:00.0000000' AS DateTime2), CAST(1245.00 AS Decimal(14, 2)), N'Transferência TED', N'TED-PAG-20261021-004', N'CONFIRMADO', 5)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (5, CAST(N'2026-10-28T11:05:00.0000000' AS DateTime2), CAST(560.00 AS Decimal(14, 2)), N'Boleto Bancário', N'BOL-PAG-20261028-005', N'CONFIRMADO', 6)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (6, CAST(N'2026-10-09T09:30:00.0000000' AS DateTime2), CAST(4500.00 AS Decimal(14, 2)), N'Transferência PIX', N'PIX-ALUGUEL-20261009', N'CONFIRMADO', 7)
INSERT [dbo].[PAGAMENTO] ([id_pagamento], [dt_pagamento], [valor_pago], [forma_pagamento], [referencia_transacao], [st_pagamento], [id_conta_pagar]) VALUES (7, CAST(N'2026-10-14T17:20:00.0000000' AS DateTime2), CAST(220.00 AS Decimal(14, 2)), N'Débito Automático', N'DEB-NET-20261014', N'CONFIRMADO', 8)
SET IDENTITY_INSERT [dbo].[PAGAMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[PRECO_CLIENTE] ON 

INSERT [dbo].[PRECO_CLIENTE] ([id_preco_cliente], [valor_acordado], [dt_inicio], [dt_fim], [criterio], [referencia_reajuste], [observacao], [id_cliente], [id_oferta]) VALUES (1, CAST(60.00 AS Decimal(14, 2)), CAST(N'2026-03-01T00:00:00.0000000' AS DateTime2), CAST(N'2026-12-31T23:59:59.0000000' AS DateTime2), N'Cliente fundador mensalista', N'Tabela congelada 2026', N'Desconto fixo no corte', 3, 1)
INSERT [dbo].[PRECO_CLIENTE] ([id_preco_cliente], [valor_acordado], [dt_inicio], [dt_fim], [criterio], [referencia_reajuste], [observacao], [id_cliente], [id_oferta]) VALUES (2, CAST(68.00 AS Decimal(14, 2)), CAST(N'2026-04-01T00:00:00.0000000' AS DateTime2), CAST(N'2026-12-31T23:59:59.0000000' AS DateTime2), N'Convénio empresa parceira', N'Acordo Comercial 2026', N'Aplicável na Matriz', 9, 4)
INSERT [dbo].[PRECO_CLIENTE] ([id_preco_cliente], [valor_acordado], [dt_inicio], [dt_fim], [criterio], [referencia_reajuste], [observacao], [id_cliente], [id_oferta]) VALUES (3, CAST(72.00 AS Decimal(14, 2)), CAST(N'2026-04-10T00:00:00.0000000' AS DateTime2), CAST(N'2026-12-31T23:59:59.0000000' AS DateTime2), N'Cliente Clube Assinatura Jardins', N'IGP-M Anual', N'Prioridade de agenda', 10, 6)
INSERT [dbo].[PRECO_CLIENTE] ([id_preco_cliente], [valor_acordado], [dt_inicio], [dt_fim], [criterio], [referencia_reajuste], [observacao], [id_cliente], [id_oferta]) VALUES (4, CAST(50.00 AS Decimal(14, 2)), CAST(N'2026-05-15T00:00:00.0000000' AS DateTime2), CAST(N'2026-11-30T23:59:59.0000000' AS DateTime2), N'Parceria influenciador local', N'Valor fixo semestral', N'Unidade Jardins', 11, 7)
INSERT [dbo].[PRECO_CLIENTE] ([id_preco_cliente], [valor_acordado], [dt_inicio], [dt_fim], [criterio], [referencia_reajuste], [observacao], [id_cliente], [id_oferta]) VALUES (5, CAST(70.00 AS Decimal(14, 2)), CAST(N'2026-06-01T00:00:00.0000000' AS DateTime2), NULL, N'Desconto vizinhança Moema', N'Sem reajuste previsto', N'Cliente recorrente quinzenal', 12, 9)
SET IDENTITY_INSERT [dbo].[PRECO_CLIENTE] OFF
GO
SET IDENTITY_INSERT [dbo].[PRODUTO] ON 

INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (1, N'Pomada Modeladora Efeito Matte 120g', N'Finalizador Capilar', N'UN', 10, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (2, N'Óleo Hidratante para Barba 30ml', N'Hidratação de Barba', N'UN', 8, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (3, N'Lâmina Descartável Inox (Caixa c/ 100)', N'Insumo de Uso Interno', N'CX', 5, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (4, N'Shampoo Mentolado Anticaspa 300ml', N'Higiene Capilar', N'UN', 12, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (5, N'Balm Pós-Barba Calmante 100g', N'Finalizador de Barba', N'UN', 10, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (6, N'Cera Modeladora Efeito Brilho 90g', N'Finalizador Capilar', N'UN', 8, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (7, N'Toalha Descartável Higiênica (Pacote c/ 50)', N'Insumo de Uso Interno', N'PCT', 15, N'ATIVO')
INSERT [dbo].[PRODUTO] ([id_produto], [nm_produto], [tipo_produto], [unidade_medida], [estoque_minimo_padrao], [st_produto]) VALUES (8, N'Loção Tônica Fortalecedora de Barba 60ml', N'Tratamento de Barba', N'UN', 6, N'ATIVO')
SET IDENTITY_INSERT [dbo].[PRODUTO] OFF
GO
SET IDENTITY_INSERT [dbo].[RECEBIMENTO] ON 

INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (1, CAST(N'2026-10-25T11:22:00.0000000' AS DateTime2), CAST(102.00 AS Decimal(14, 2)), N'Cartão de Crédito', N'NSU-900112', N'CONFIRMADO', CAST(2.04 AS Decimal(14, 2)), N'QUITACAO', 1)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (2, CAST(N'2026-10-25T11:23:00.0000000' AS DateTime2), CAST(20.00 AS Decimal(14, 2)), N'PIX', N'PIX-DUPLICADO-999', N'ESTORNADO', CAST(0.00 AS Decimal(14, 2)), N'COBRANCA_INDEVIDA', 1)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (3, CAST(N'2026-10-25T11:25:00.0000000' AS DateTime2), CAST(80.00 AS Decimal(14, 2)), N'PIX', N'PIX-REC-900115', N'CONFIRMADO', CAST(0.00 AS Decimal(14, 2)), N'QUITACAO', 2)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (4, CAST(N'2026-10-27T10:26:00.0000000' AS DateTime2), CAST(128.00 AS Decimal(14, 2)), N'Cartão de Débito', N'NSU-900201', N'CONFIRMADO', CAST(1.92 AS Decimal(14, 2)), N'QUITACAO', 3)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (5, CAST(N'2026-10-27T12:16:00.0000000' AS DateTime2), CAST(123.25 AS Decimal(14, 2)), N'Cartão de Crédito', N'NSU-900202', N'CONFIRMADO', CAST(3.70 AS Decimal(14, 2)), N'QUITACAO', 4)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (6, CAST(N'2026-10-28T14:46:00.0000000' AS DateTime2), CAST(50.00 AS Decimal(14, 2)), N'PIX', N'PIX-REC-900203', N'CONFIRMADO', CAST(0.00 AS Decimal(14, 2)), N'QUITACAO', 5)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (7, CAST(N'2026-10-28T14:47:00.0000000' AS DateTime2), CAST(50.00 AS Decimal(14, 2)), N'Cartão de Débito', N'NSU-ERRO-900204', N'ESTORNADO', CAST(0.75 AS Decimal(14, 2)), N'COBRANCA_INDEVIDA', 5)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (8, CAST(N'2026-10-29T17:46:00.0000000' AS DateTime2), CAST(118.90 AS Decimal(14, 2)), N'PIX', N'PIX-REC-900205', N'CONFIRMADO', CAST(0.00 AS Decimal(14, 2)), N'QUITACAO', 6)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (9, CAST(N'2026-10-27T10:32:00.0000000' AS DateTime2), CAST(68.00 AS Decimal(14, 2)), N'PIX', N'PIX-REC-900206', N'CONFIRMADO', CAST(0.00 AS Decimal(14, 2)), N'QUITACAO', 7)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (10, CAST(N'2026-10-27T12:22:00.0000000' AS DateTime2), CAST(142.00 AS Decimal(14, 2)), N'Cartão de Crédito', N'NSU-900207', N'CONFIRMADO', CAST(4.26 AS Decimal(14, 2)), N'QUITACAO', 8)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (11, CAST(N'2026-10-27T12:23:00.0000000' AS DateTime2), CAST(15.00 AS Decimal(14, 2)), N'Dinheiro', N'CAIXA-ERR-900208', N'ESTORNADO', CAST(0.00 AS Decimal(14, 2)), N'COBRANCA_INDEVIDA', 8)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (12, CAST(N'2026-10-29T17:55:00.0000000' AS DateTime2), CAST(32.00 AS Decimal(14, 2)), N'Cartão de Débito', N'NSU-900209', N'CONFIRMADO', CAST(0.48 AS Decimal(14, 2)), N'QUITACAO', 9)
INSERT [dbo].[RECEBIMENTO] ([id_recebimento], [dt_recebimento], [valor_recebido], [forma_pagamento], [referencia_transacao], [st_recebimento], [valor_taxa], [tipo_recebimento], [id_conta_receber]) VALUES (13, CAST(N'2026-10-30T14:15:00.0000000' AS DateTime2), CAST(110.00 AS Decimal(14, 2)), N'Dinheiro', N'CAIXA-BALCAO-900210', N'CONFIRMADO', CAST(0.00 AS Decimal(14, 2)), N'QUITACAO', 10)
SET IDENTITY_INSERT [dbo].[RECEBIMENTO] OFF
GO
SET IDENTITY_INSERT [dbo].[REGRA_BENEFICIO] ON 

INSERT [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio], [nm_regra], [tipo_regra], [qtd_cortes_exigida], [criterio_elegibilidade], [dt_inicio], [dt_fim], [st_regra], [id_barbearia]) VALUES (1, N'Fidelidade 10 Cortes', N'FIDELIDADE_CORTES', 10, N'A cada 10 cortes pagos, ganha 1 cortesia de corte ou barba.', CAST(N'2026-01-10T00:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 1)
INSERT [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio], [nm_regra], [tipo_regra], [qtd_cortes_exigida], [criterio_elegibilidade], [dt_inicio], [dt_fim], [st_regra], [id_barbearia]) VALUES (2, N'Cortesia Mês de Aniversário', N'ANIVERSARIO', NULL, N'Cliente ativo com pelo menos 3 atendimentos anteriores ganha 1 serviço elegível no mês de aniversário.', CAST(N'2026-01-10T00:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 1)
INSERT [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio], [nm_regra], [tipo_regra], [qtd_cortes_exigida], [criterio_elegibilidade], [dt_inicio], [dt_fim], [st_regra], [id_barbearia]) VALUES (3, N'Fidelidade 10 Cortes Jardins', N'FIDELIDADE_CORTES', 10, N'Acumulou 10 cortes pagos na unidade Jardins, ganha 1 corte grátis.', CAST(N'2026-02-15T00:00:00.0000000' AS DateTime2), NULL, N'ATIVA', 2)
INSERT [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio], [nm_regra], [tipo_regra], [qtd_cortes_exigida], [criterio_elegibilidade], [dt_inicio], [dt_fim], [st_regra], [id_barbearia]) VALUES (4, N'Campanha Indique um Amigo Moema', N'INDICACAO', NULL, N'Indicou novo cliente que concluiu o primeiro atendimento pago.', CAST(N'2026-03-01T00:00:00.0000000' AS DateTime2), CAST(N'2026-12-31T23:59:59.0000000' AS DateTime2), N'ATIVA', 3)
SET IDENTITY_INSERT [dbo].[REGRA_BENEFICIO] OFF
GO
INSERT [dbo].[RESGATA_CORTESIA] ([id_cortesia], [id_item_agendamento]) VALUES (1, 3)
INSERT [dbo].[RESGATA_CORTESIA] ([id_cortesia], [id_item_agendamento]) VALUES (2, 8)
INSERT [dbo].[RESGATA_CORTESIA] ([id_cortesia], [id_item_agendamento]) VALUES (3, 12)
GO
SET IDENTITY_INSERT [dbo].[SERVICO] ON 

INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (1, N'Corte Masculino Clássico', N'CABELO')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (2, N'Barba Terapia com Toalha Quente', N'BARBA')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (3, N'Design de Sobrancelha na Navalha', N'SOBRANCELHA')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (4, N'Corte Degradê (Fade) na Navalha', N'CABELO')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (5, N'Pigmentação e Alinhamento de Barba', N'BARBA')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (6, N'Hidratação Capilar Profunda', N'CABELO')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (7, N'Camuflagem de Fios Brancos', N'CABELO')
INSERT [dbo].[SERVICO] ([id_servico], [nm_servico], [categoria_servico]) VALUES (8, N'Raspar Cabeça na Máquina/Navalha', N'CABELO')
SET IDENTITY_INSERT [dbo].[SERVICO] OFF
GO
SET IDENTITY_INSERT [dbo].[SERVICO_BENEFICIO] ON 

INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (1, 1, 1)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (2, 2, 1)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (3, 1, 2)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (4, 2, 2)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (5, 3, 2)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (6, 1, 3)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (7, 4, 3)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (8, 4, 4)
INSERT [dbo].[SERVICO_BENEFICIO] ([id_servico_beneficio], [id_servico], [id_regra_beneficio]) VALUES (9, 6, 4)
SET IDENTITY_INSERT [dbo].[SERVICO_BENEFICIO] OFF
GO
SET IDENTITY_INSERT [dbo].[USUARIO] ON 

INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (1, N'Carlos Mendes (Gestor/Barbeiro)', N'carlos.mendes@estudioxxi.com.br', N'HASH_SHA256_A1B2C3', N'11988881111', CAST(N'2026-01-10T08:30:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (2, N'Rafael Costa (Barbeiro)', N'rafael.costa@estudioxxi.com.br', N'HASH_SHA256_D4E5F6', N'11988882222', CAST(N'2026-01-12T09:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (3, N'Lucas Oliveira (Cliente)', N'lucas.oliveira@email.com', N'HASH_SHA256_G7H8I9', N'11977773333', CAST(N'2026-03-01T14:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (4, N'Marcos Souza (Cliente)', N'marcos.souza@email.com', N'HASH_SHA256_J0K1L2', N'11977774444', CAST(N'2026-03-05T16:20:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (5, N'André Silva (Gestor/Barbeiro)', N'andre.silva@estudioxxi.com.br', N'HASH_SHA256_M3N4O5', N'11988883333', CAST(N'2026-03-01T09:30:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (6, N'Bruno Rocha (Barbeiro)', N'bruno.rocha@estudioxxi.com.br', N'HASH_SHA256_P6Q7R8', N'11988884444', CAST(N'2026-03-02T10:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (7, N'Diego Martins (Barbeiro)', N'diego.martins@estudioxxi.com.br', N'HASH_SHA256_S9T0U1', N'11988885555', CAST(N'2026-04-10T11:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (8, N'Felipe Almeida (Barbeiro)', N'felipe.almeida@estudioxxi.com.br', N'HASH_SHA256_V2W3X4', N'11988886666', CAST(N'2026-05-20T09:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (9, N'Gabriel Santos (Cliente)', N'gabriel.santos@email.com', N'HASH_SHA256_C1001', N'11977775555', CAST(N'2026-04-01T12:00:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (10, N'Henrique Lima (Cliente)', N'henrique.lima@email.com', N'HASH_SHA256_C1002', N'11977776666', CAST(N'2026-04-05T15:30:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (11, N'Igor Pereira (Cliente)', N'igor.pereira@email.com', N'HASH_SHA256_C1003', N'11977777777', CAST(N'2026-05-12T18:10:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (12, N'João Vitor Ferreira (Cliente)', N'joao.ferreira@email.com', N'HASH_SHA256_C1004', N'11977778888', CAST(N'2026-06-01T11:45:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (13, N'Leonardo Gomes (Cliente)', N'leonardo.gomes@email.com', N'HASH_SHA256_C1005', N'11977779999', CAST(N'2026-06-15T14:20:00.0000000' AS DateTime2), N'ATIVO')
INSERT [dbo].[USUARIO] ([id_usuario], [nm_usuario], [email_login], [senha_hash], [telefone], [dt_cadastro], [st_usuario]) VALUES (14, N'Matheus Ribeiro (Cliente)', N'matheus.ribeiro@email.com', N'HASH_SHA256_C1006', N'11976661111', CAST(N'2026-07-01T17:00:00.0000000' AS DateTime2), N'ATIVO')
SET IDENTITY_INSERT [dbo].[USUARIO] OFF
GO
SET IDENTITY_INSERT [dbo].[UTILIZACAO_CREDITO] ON 

INSERT [dbo].[UTILIZACAO_CREDITO] ([id_utilizacao_credito], [dt_utilizacao], [valor_utilizado], [st_utilizacao], [id_credito], [id_conta_receber]) VALUES (1, CAST(N'2026-10-25T11:24:00.0000000' AS DateTime2), CAST(15.00 AS Decimal(14, 2)), N'CONFIRMADA', 1, 2)
INSERT [dbo].[UTILIZACAO_CREDITO] ([id_utilizacao_credito], [dt_utilizacao], [valor_utilizado], [st_utilizacao], [id_credito], [id_conta_receber]) VALUES (2, CAST(N'2026-10-27T10:31:00.0000000' AS DateTime2), CAST(20.00 AS Decimal(14, 2)), N'CONFIRMADA', 2, 7)
INSERT [dbo].[UTILIZACAO_CREDITO] ([id_utilizacao_credito], [dt_utilizacao], [valor_utilizado], [st_utilizacao], [id_credito], [id_conta_receber]) VALUES (3, CAST(N'2026-10-29T17:54:00.0000000' AS DateTime2), CAST(30.00 AS Decimal(14, 2)), N'CONFIRMADA', 3, 9)
SET IDENTITY_INSERT [dbo].[UTILIZACAO_CREDITO] OFF
GO
SET IDENTITY_INSERT [dbo].[VENDA] ON 

INSERT [dbo].[VENDA] ([id_venda], [dt_venda], [st_venda], [observacao], [id_barbearia], [id_cliente]) VALUES (1, CAST(N'2026-10-25T11:20:00.0000000' AS DateTime2), N'CONCLUIDA', N'Venda no balcão após atendimento', 1, 3)
INSERT [dbo].[VENDA] ([id_venda], [dt_venda], [st_venda], [observacao], [id_barbearia], [id_cliente]) VALUES (2, CAST(N'2026-10-27T10:30:00.0000000' AS DateTime2), N'CONCLUIDA', N'Kit pós-barba vendido após atendimento #3', 1, 9)
INSERT [dbo].[VENDA] ([id_venda], [dt_venda], [st_venda], [observacao], [id_barbearia], [id_cliente]) VALUES (3, CAST(N'2026-10-27T12:20:00.0000000' AS DateTime2), N'CONCLUIDA', N'Produtos capilares vendidos na receção Jardins', 2, 10)
INSERT [dbo].[VENDA] ([id_venda], [dt_venda], [st_venda], [observacao], [id_barbearia], [id_cliente]) VALUES (4, CAST(N'2026-10-29T17:50:00.0000000' AS DateTime2), N'CONCLUIDA', N'Venda de loção fortalecedora em Moema', 3, 12)
INSERT [dbo].[VENDA] ([id_venda], [dt_venda], [st_venda], [observacao], [id_barbearia], [id_cliente]) VALUES (5, CAST(N'2026-10-30T14:10:00.0000000' AS DateTime2), N'CONCLUIDA', N'Venda de balcão para cliente passante não identificado', 1, NULL)
SET IDENTITY_INSERT [dbo].[VENDA] OFF
GO
/****** Objeto:  Index [UQ_ATENDIMENTO_id_agendamento]    Data do Script: 01/11/2026 15:08:23 ******/
ALTER TABLE [dbo].[ATENDIMENTO] ADD  CONSTRAINT [UQ_ATENDIMENTO_id_agendamento] UNIQUE NONCLUSTERED 
(
	[id_agendamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UX_ITEM_AGENDAMENTO_AG_OFERTA]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_ITEM_AGENDAMENTO_AG_OFERTA] ON [dbo].[ITEM_AGENDAMENTO]
(
	[id_agendamento] ASC,
	[id_oferta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UX_ITEM_COMBO_COMBO_SERVICO]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_ITEM_COMBO_COMBO_SERVICO] ON [dbo].[ITEM_COMBO]
(
	[id_combo] ASC,
	[id_servico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UX_ITEM_COMPRA_COMPRA_PRODUTO]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_ITEM_COMPRA_COMPRA_PRODUTO] ON [dbo].[ITEM_COMPRA]
(
	[id_compra] ASC,
	[id_produto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UX_ITEM_VENDA_VENDA_PRODUTO]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_ITEM_VENDA_VENDA_PRODUTO] ON [dbo].[ITEM_VENDA]
(
	[id_venda] ASC,
	[id_produto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UQ_RESGATA_CORTESIA_id_cortesia]    Data do Script: 01/11/2026 15:08:23 ******/
ALTER TABLE [dbo].[RESGATA_CORTESIA] ADD  CONSTRAINT [UQ_RESGATA_CORTESIA_id_cortesia] UNIQUE NONCLUSTERED 
(
	[id_cortesia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UQ_RESGATA_CORTESIA_id_item_agendamento]    Data do Script: 01/11/2026 15:08:23 ******/
ALTER TABLE [dbo].[RESGATA_CORTESIA] ADD  CONSTRAINT [UQ_RESGATA_CORTESIA_id_item_agendamento] UNIQUE NONCLUSTERED 
(
	[id_item_agendamento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Objeto:  Index [UX_SERVICO_BENEFICIO_REGRA_SERVICO]    Data do Script: 01/11/2026 15:08:23 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_SERVICO_BENEFICIO_REGRA_SERVICO] ON [dbo].[SERVICO_BENEFICIO]
(
	[id_regra_beneficio] ASC,
	[id_servico] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Objeto:  Index [UQ_USUARIO_email_login]    Data do Script: 01/11/2026 15:08:23 ******/
ALTER TABLE [dbo].[USUARIO] ADD  CONSTRAINT [UQ_USUARIO_email_login] UNIQUE NONCLUSTERED 
(
	[email_login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_AGENDAMENTO_ALOCACAO] FOREIGN KEY([id_alocacao])
REFERENCES [dbo].[ALOCACAO] ([id_alocacao])
GO
ALTER TABLE [dbo].[AGENDAMENTO] CHECK CONSTRAINT [FK_AGENDAMENTO_ALOCACAO]
GO
ALTER TABLE [dbo].[AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_AGENDAMENTO_CLIENTE] FOREIGN KEY([id_cliente])
REFERENCES [dbo].[CLIENTE] ([id_usuario])
GO
ALTER TABLE [dbo].[AGENDAMENTO] CHECK CONSTRAINT [FK_AGENDAMENTO_CLIENTE]
GO
ALTER TABLE [dbo].[ALOCACAO]  WITH CHECK ADD  CONSTRAINT [FK_ALOCACAO_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[ALOCACAO] CHECK CONSTRAINT [FK_ALOCACAO_BARBEARIA]
GO
ALTER TABLE [dbo].[ALOCACAO]  WITH CHECK ADD  CONSTRAINT [FK_ALOCACAO_FUNCIONARIO] FOREIGN KEY([id_funcionario])
REFERENCES [dbo].[FUNCIONARIO] ([id_usuario])
GO
ALTER TABLE [dbo].[ALOCACAO] CHECK CONSTRAINT [FK_ALOCACAO_FUNCIONARIO]
GO
ALTER TABLE [dbo].[ATENDIMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ATENDIMENTO_AGENDAMENTO] FOREIGN KEY([id_agendamento])
REFERENCES [dbo].[AGENDAMENTO] ([id_agendamento])
GO
ALTER TABLE [dbo].[ATENDIMENTO] CHECK CONSTRAINT [FK_ATENDIMENTO_AGENDAMENTO]
GO
ALTER TABLE [dbo].[ATENDIMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ATENDIMENTO_ALOCACAO] FOREIGN KEY([id_alocacao])
REFERENCES [dbo].[ALOCACAO] ([id_alocacao])
GO
ALTER TABLE [dbo].[ATENDIMENTO] CHECK CONSTRAINT [FK_ATENDIMENTO_ALOCACAO]
GO
ALTER TABLE [dbo].[CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_CLIENTE_USUARIO] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[USUARIO] ([id_usuario])
GO
ALTER TABLE [dbo].[CLIENTE] CHECK CONSTRAINT [FK_CLIENTE_USUARIO]
GO
ALTER TABLE [dbo].[COMBO]  WITH CHECK ADD  CONSTRAINT [FK_COMBO_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[COMBO] CHECK CONSTRAINT [FK_COMBO_BARBEARIA]
GO
ALTER TABLE [dbo].[COMPRA]  WITH CHECK ADD  CONSTRAINT [FK_COMPRA_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[COMPRA] CHECK CONSTRAINT [FK_COMPRA_BARBEARIA]
GO
ALTER TABLE [dbo].[COMPRA]  WITH CHECK ADD  CONSTRAINT [FK_COMPRA_FORNECEDOR] FOREIGN KEY([id_fornecedor])
REFERENCES [dbo].[FORNECEDOR] ([id_fornecedor])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[COMPRA] CHECK CONSTRAINT [FK_COMPRA_FORNECEDOR]
GO
ALTER TABLE [dbo].[CONTA_PAGAR]  WITH CHECK ADD  CONSTRAINT [FK_CONTA_PAGAR_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[CONTA_PAGAR] CHECK CONSTRAINT [FK_CONTA_PAGAR_BARBEARIA]
GO
ALTER TABLE [dbo].[CONTA_PAGAR]  WITH CHECK ADD  CONSTRAINT [FK_CONTA_PAGAR_COMPRA] FOREIGN KEY([id_compra])
REFERENCES [dbo].[COMPRA] ([id_compra])
GO
ALTER TABLE [dbo].[CONTA_PAGAR] CHECK CONSTRAINT [FK_CONTA_PAGAR_COMPRA]
GO
ALTER TABLE [dbo].[CONTA_RECEBER]  WITH CHECK ADD  CONSTRAINT [FK_CONTA_RECEBER_ATENDIMENTO] FOREIGN KEY([id_atendimento])
REFERENCES [dbo].[ATENDIMENTO] ([id_atendimento])
GO
ALTER TABLE [dbo].[CONTA_RECEBER] CHECK CONSTRAINT [FK_CONTA_RECEBER_ATENDIMENTO]
GO
ALTER TABLE [dbo].[CONTA_RECEBER]  WITH CHECK ADD  CONSTRAINT [FK_CONTA_RECEBER_VENDA] FOREIGN KEY([id_venda])
REFERENCES [dbo].[VENDA] ([id_venda])
GO
ALTER TABLE [dbo].[CONTA_RECEBER] CHECK CONSTRAINT [FK_CONTA_RECEBER_VENDA]
GO
ALTER TABLE [dbo].[CORTESIA]  WITH CHECK ADD  CONSTRAINT [FK_CORTESIA_ATENDIMENTO] FOREIGN KEY([id_atendimento])
REFERENCES [dbo].[ATENDIMENTO] ([id_atendimento])
GO
ALTER TABLE [dbo].[CORTESIA] CHECK CONSTRAINT [FK_CORTESIA_ATENDIMENTO]
GO
ALTER TABLE [dbo].[CORTESIA]  WITH CHECK ADD  CONSTRAINT [FK_CORTESIA_CLIENTE] FOREIGN KEY([id_cliente])
REFERENCES [dbo].[CLIENTE] ([id_usuario])
GO
ALTER TABLE [dbo].[CORTESIA] CHECK CONSTRAINT [FK_CORTESIA_CLIENTE]
GO
ALTER TABLE [dbo].[CORTESIA]  WITH CHECK ADD  CONSTRAINT [FK_CORTESIA_REGRA_BENEFICIO] FOREIGN KEY([id_regra_beneficio])
REFERENCES [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio])
GO
ALTER TABLE [dbo].[CORTESIA] CHECK CONSTRAINT [FK_CORTESIA_REGRA_BENEFICIO]
GO
ALTER TABLE [dbo].[CREDITO_CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_CREDITO_CLIENTE_ATENDIMENTO] FOREIGN KEY([id_atendimento])
REFERENCES [dbo].[ATENDIMENTO] ([id_atendimento])
GO
ALTER TABLE [dbo].[CREDITO_CLIENTE] CHECK CONSTRAINT [FK_CREDITO_CLIENTE_ATENDIMENTO]
GO
ALTER TABLE [dbo].[CREDITO_CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_CREDITO_CLIENTE_CLIENTE] FOREIGN KEY([id_cliente])
REFERENCES [dbo].[CLIENTE] ([id_usuario])
GO
ALTER TABLE [dbo].[CREDITO_CLIENTE] CHECK CONSTRAINT [FK_CREDITO_CLIENTE_CLIENTE]
GO
ALTER TABLE [dbo].[DEVOLUCAO_RECEBIMENTO]  WITH CHECK ADD  CONSTRAINT [FK_DEVOLUCAO_RECEBIMENTO_RECEBIMENTO] FOREIGN KEY([id_recebimento])
REFERENCES [dbo].[RECEBIMENTO] ([id_recebimento])
GO
ALTER TABLE [dbo].[DEVOLUCAO_RECEBIMENTO] CHECK CONSTRAINT [FK_DEVOLUCAO_RECEBIMENTO_RECEBIMENTO]
GO
ALTER TABLE [dbo].[FUNCIONARIO]  WITH CHECK ADD  CONSTRAINT [FK_FUNCIONARIO_USUARIO] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[USUARIO] ([id_usuario])
GO
ALTER TABLE [dbo].[FUNCIONARIO] CHECK CONSTRAINT [FK_FUNCIONARIO_USUARIO]
GO
ALTER TABLE [dbo].[GESTAO_BARBEARIA]  WITH CHECK ADD  CONSTRAINT [FK_GESTAO_BARBEARIA_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[GESTAO_BARBEARIA] CHECK CONSTRAINT [FK_GESTAO_BARBEARIA_BARBEARIA]
GO
ALTER TABLE [dbo].[GESTAO_BARBEARIA]  WITH CHECK ADD  CONSTRAINT [FK_GESTAO_BARBEARIA_USUARIO] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[USUARIO] ([id_usuario])
GO
ALTER TABLE [dbo].[GESTAO_BARBEARIA] CHECK CONSTRAINT [FK_GESTAO_BARBEARIA_USUARIO]
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_AGENDAMENTO_AGENDAMENTO] FOREIGN KEY([id_agendamento])
REFERENCES [dbo].[AGENDAMENTO] ([id_agendamento])
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO] CHECK CONSTRAINT [FK_ITEM_AGENDAMENTO_AGENDAMENTO]
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_AGENDAMENTO_COMBO] FOREIGN KEY([id_combo])
REFERENCES [dbo].[COMBO] ([id_combo])
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO] CHECK CONSTRAINT [FK_ITEM_AGENDAMENTO_COMBO]
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_AGENDAMENTO_OFERTA_SERVICO] FOREIGN KEY([id_oferta])
REFERENCES [dbo].[OFERTA_SERVICO] ([id_oferta])
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO] CHECK CONSTRAINT [FK_ITEM_AGENDAMENTO_OFERTA_SERVICO]
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_AGENDAMENTO_PRECO_CLIENTE] FOREIGN KEY([id_preco_cliente])
REFERENCES [dbo].[PRECO_CLIENTE] ([id_preco_cliente])
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO] CHECK CONSTRAINT [FK_ITEM_AGENDAMENTO_PRECO_CLIENTE]
GO
ALTER TABLE [dbo].[ITEM_COMBO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_COMBO_COMBO] FOREIGN KEY([id_combo])
REFERENCES [dbo].[COMBO] ([id_combo])
GO
ALTER TABLE [dbo].[ITEM_COMBO] CHECK CONSTRAINT [FK_ITEM_COMBO_COMBO]
GO
ALTER TABLE [dbo].[ITEM_COMBO]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_COMBO_SERVICO] FOREIGN KEY([id_servico])
REFERENCES [dbo].[SERVICO] ([id_servico])
GO
ALTER TABLE [dbo].[ITEM_COMBO] CHECK CONSTRAINT [FK_ITEM_COMBO_SERVICO]
GO
ALTER TABLE [dbo].[ITEM_COMPRA]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_COMPRA_COMPRA] FOREIGN KEY([id_compra])
REFERENCES [dbo].[COMPRA] ([id_compra])
GO
ALTER TABLE [dbo].[ITEM_COMPRA] CHECK CONSTRAINT [FK_ITEM_COMPRA_COMPRA]
GO
ALTER TABLE [dbo].[ITEM_COMPRA]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_COMPRA_PRODUTO] FOREIGN KEY([id_produto])
REFERENCES [dbo].[PRODUTO] ([id_produto])
GO
ALTER TABLE [dbo].[ITEM_COMPRA] CHECK CONSTRAINT [FK_ITEM_COMPRA_PRODUTO]
GO
ALTER TABLE [dbo].[ITEM_VENDA]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_VENDA_PRODUTO] FOREIGN KEY([id_produto])
REFERENCES [dbo].[PRODUTO] ([id_produto])
GO
ALTER TABLE [dbo].[ITEM_VENDA] CHECK CONSTRAINT [FK_ITEM_VENDA_PRODUTO]
GO
ALTER TABLE [dbo].[ITEM_VENDA]  WITH CHECK ADD  CONSTRAINT [FK_ITEM_VENDA_VENDA] FOREIGN KEY([id_venda])
REFERENCES [dbo].[VENDA] ([id_venda])
GO
ALTER TABLE [dbo].[ITEM_VENDA] CHECK CONSTRAINT [FK_ITEM_VENDA_VENDA]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ALOCACAO] FOREIGN KEY([id_alocacao])
REFERENCES [dbo].[ALOCACAO] ([id_alocacao])
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ALOCACAO]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ITEM_COMPRA] FOREIGN KEY([id_item_compra])
REFERENCES [dbo].[ITEM_COMPRA] ([id_item_compra])
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ITEM_COMPRA]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ITEM_VENDA] FOREIGN KEY([id_item_venda])
REFERENCES [dbo].[ITEM_VENDA] ([id_item_venda])
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_ITEM_VENDA]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_PRODUTO] FOREIGN KEY([id_produto])
REFERENCES [dbo].[PRODUTO] ([id_produto])
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [FK_MOVIMENTACAO_ESTOQUE_PRODUTO]
GO
ALTER TABLE [dbo].[OFERTA_SERVICO]  WITH CHECK ADD  CONSTRAINT [FK_OFERTA_SERVICO_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[OFERTA_SERVICO] CHECK CONSTRAINT [FK_OFERTA_SERVICO_BARBEARIA]
GO
ALTER TABLE [dbo].[OFERTA_SERVICO]  WITH CHECK ADD  CONSTRAINT [FK_OFERTA_SERVICO_SERVICO] FOREIGN KEY([id_servico])
REFERENCES [dbo].[SERVICO] ([id_servico])
GO
ALTER TABLE [dbo].[OFERTA_SERVICO] CHECK CONSTRAINT [FK_OFERTA_SERVICO_SERVICO]
GO
ALTER TABLE [dbo].[PAGAMENTO]  WITH CHECK ADD  CONSTRAINT [FK_PAGAMENTO_CONTA_PAGAR] FOREIGN KEY([id_conta_pagar])
REFERENCES [dbo].[CONTA_PAGAR] ([id_conta_pagar])
GO
ALTER TABLE [dbo].[PAGAMENTO] CHECK CONSTRAINT [FK_PAGAMENTO_CONTA_PAGAR]
GO
ALTER TABLE [dbo].[PRECO_CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_PRECO_CLIENTE_CLIENTE] FOREIGN KEY([id_cliente])
REFERENCES [dbo].[CLIENTE] ([id_usuario])
GO
ALTER TABLE [dbo].[PRECO_CLIENTE] CHECK CONSTRAINT [FK_PRECO_CLIENTE_CLIENTE]
GO
ALTER TABLE [dbo].[PRECO_CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_PRECO_CLIENTE_OFERTA_SERVICO] FOREIGN KEY([id_oferta])
REFERENCES [dbo].[OFERTA_SERVICO] ([id_oferta])
GO
ALTER TABLE [dbo].[PRECO_CLIENTE] CHECK CONSTRAINT [FK_PRECO_CLIENTE_OFERTA_SERVICO]
GO
ALTER TABLE [dbo].[RECEBIMENTO]  WITH CHECK ADD  CONSTRAINT [FK_RECEBIMENTO_CONTA_RECEBER] FOREIGN KEY([id_conta_receber])
REFERENCES [dbo].[CONTA_RECEBER] ([id_conta_receber])
GO
ALTER TABLE [dbo].[RECEBIMENTO] CHECK CONSTRAINT [FK_RECEBIMENTO_CONTA_RECEBER]
GO
ALTER TABLE [dbo].[REGRA_BENEFICIO]  WITH CHECK ADD  CONSTRAINT [FK_REGRA_BENEFICIO_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[REGRA_BENEFICIO] CHECK CONSTRAINT [FK_REGRA_BENEFICIO_BARBEARIA]
GO
ALTER TABLE [dbo].[RESGATA_CORTESIA]  WITH CHECK ADD  CONSTRAINT [FK_RESGATA_CORTESIA_CORTESIA] FOREIGN KEY([id_cortesia])
REFERENCES [dbo].[CORTESIA] ([id_cortesia])
GO
ALTER TABLE [dbo].[RESGATA_CORTESIA] CHECK CONSTRAINT [FK_RESGATA_CORTESIA_CORTESIA]
GO
ALTER TABLE [dbo].[RESGATA_CORTESIA]  WITH CHECK ADD  CONSTRAINT [FK_RESGATA_CORTESIA_ITEM_AGENDAMENTO] FOREIGN KEY([id_item_agendamento])
REFERENCES [dbo].[ITEM_AGENDAMENTO] ([id_item_agendamento])
GO
ALTER TABLE [dbo].[RESGATA_CORTESIA] CHECK CONSTRAINT [FK_RESGATA_CORTESIA_ITEM_AGENDAMENTO]
GO
ALTER TABLE [dbo].[SERVICO_BENEFICIO]  WITH CHECK ADD  CONSTRAINT [FK_SERVICO_BENEFICIO_REGRA_BENEFICIO] FOREIGN KEY([id_regra_beneficio])
REFERENCES [dbo].[REGRA_BENEFICIO] ([id_regra_beneficio])
GO
ALTER TABLE [dbo].[SERVICO_BENEFICIO] CHECK CONSTRAINT [FK_SERVICO_BENEFICIO_REGRA_BENEFICIO]
GO
ALTER TABLE [dbo].[SERVICO_BENEFICIO]  WITH CHECK ADD  CONSTRAINT [FK_SERVICO_BENEFICIO_SERVICO] FOREIGN KEY([id_servico])
REFERENCES [dbo].[SERVICO] ([id_servico])
GO
ALTER TABLE [dbo].[SERVICO_BENEFICIO] CHECK CONSTRAINT [FK_SERVICO_BENEFICIO_SERVICO]
GO
ALTER TABLE [dbo].[UTILIZACAO_CREDITO]  WITH CHECK ADD  CONSTRAINT [FK_UTILIZACAO_CREDITO_CONTA_RECEBER] FOREIGN KEY([id_conta_receber])
REFERENCES [dbo].[CONTA_RECEBER] ([id_conta_receber])
GO
ALTER TABLE [dbo].[UTILIZACAO_CREDITO] CHECK CONSTRAINT [FK_UTILIZACAO_CREDITO_CONTA_RECEBER]
GO
ALTER TABLE [dbo].[UTILIZACAO_CREDITO]  WITH CHECK ADD  CONSTRAINT [FK_UTILIZACAO_CREDITO_CREDITO_CLIENTE] FOREIGN KEY([id_credito])
REFERENCES [dbo].[CREDITO_CLIENTE] ([id_credito])
GO
ALTER TABLE [dbo].[UTILIZACAO_CREDITO] CHECK CONSTRAINT [FK_UTILIZACAO_CREDITO_CREDITO_CLIENTE]
GO
ALTER TABLE [dbo].[VENDA]  WITH CHECK ADD  CONSTRAINT [FK_VENDA_BARBEARIA] FOREIGN KEY([id_barbearia])
REFERENCES [dbo].[BARBEARIA] ([id_barbearia])
GO
ALTER TABLE [dbo].[VENDA] CHECK CONSTRAINT [FK_VENDA_BARBEARIA]
GO
ALTER TABLE [dbo].[VENDA]  WITH CHECK ADD  CONSTRAINT [FK_VENDA_CLIENTE] FOREIGN KEY([id_cliente])
REFERENCES [dbo].[CLIENTE] ([id_usuario])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[VENDA] CHECK CONSTRAINT [FK_VENDA_CLIENTE]
GO
ALTER TABLE [dbo].[COMBO]  WITH CHECK ADD  CONSTRAINT [CK_COMBO_DESCONTO] CHECK  (([percentual_desconto]>=(0) AND [percentual_desconto]<=(100)))
GO
ALTER TABLE [dbo].[COMBO] CHECK CONSTRAINT [CK_COMBO_DESCONTO]
GO
ALTER TABLE [dbo].[CONTA_PAGAR]  WITH CHECK ADD  CONSTRAINT [CK_CONTA_PAGAR_VALOR] CHECK  (([valor_devido]>=(0)))
GO
ALTER TABLE [dbo].[CONTA_PAGAR] CHECK CONSTRAINT [CK_CONTA_PAGAR_VALOR]
GO
ALTER TABLE [dbo].[CONTA_RECEBER]  WITH CHECK ADD  CONSTRAINT [CK_CONTA_RECEBER_ORIGEM_XOR] CHECK  (([id_atendimento] IS NOT NULL AND [id_venda] IS NULL OR [id_atendimento] IS NULL AND [id_venda] IS NOT NULL))
GO
ALTER TABLE [dbo].[CONTA_RECEBER] CHECK CONSTRAINT [CK_CONTA_RECEBER_ORIGEM_XOR]
GO
ALTER TABLE [dbo].[CONTA_RECEBER]  WITH CHECK ADD  CONSTRAINT [CK_CONTA_RECEBER_VALOR] CHECK  (([valor_devido]>=(0)))
GO
ALTER TABLE [dbo].[CONTA_RECEBER] CHECK CONSTRAINT [CK_CONTA_RECEBER_VALOR]
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO]  WITH CHECK ADD  CONSTRAINT [CK_ITEM_AG_DESCONTO] CHECK  (([percentual_desconto_aplicado]>=(0) AND [percentual_desconto_aplicado]<=(100)))
GO
ALTER TABLE [dbo].[ITEM_AGENDAMENTO] CHECK CONSTRAINT [CK_ITEM_AG_DESCONTO]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [CK_MOVIMENTACAO_ORIGEM] CHECK  (([id_item_compra] IS NULL OR [id_item_venda] IS NULL))
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [CK_MOVIMENTACAO_ORIGEM]
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE]  WITH CHECK ADD  CONSTRAINT [CK_MOVIMENTACAO_QTD_POSITIVA] CHECK  (([quantidade]>(0)))
GO
ALTER TABLE [dbo].[MOVIMENTACAO_ESTOQUE] CHECK CONSTRAINT [CK_MOVIMENTACAO_QTD_POSITIVA]
GO
ALTER TABLE [dbo].[PAGAMENTO]  WITH CHECK ADD  CONSTRAINT [CK_PAGAMENTO_VALOR] CHECK  (([valor_pago]>(0)))
GO
ALTER TABLE [dbo].[PAGAMENTO] CHECK CONSTRAINT [CK_PAGAMENTO_VALOR]
GO
ALTER TABLE [dbo].[RECEBIMENTO]  WITH CHECK ADD  CONSTRAINT [CK_RECEBIMENTO_VALOR] CHECK  (([valor_recebido]>(0)))
GO
ALTER TABLE [dbo].[RECEBIMENTO] CHECK CONSTRAINT [CK_RECEBIMENTO_VALOR]
GO
USE [master]
GO
ALTER DATABASE [DB_estudioXXI] SET  READ_WRITE 
GO
