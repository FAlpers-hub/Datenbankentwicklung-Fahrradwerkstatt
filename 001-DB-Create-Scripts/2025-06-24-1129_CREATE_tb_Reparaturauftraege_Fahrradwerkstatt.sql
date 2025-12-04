USE [FahrradWerkstatt]
GO

/****** Object:  Table [dbo].[tb_Reparaturauftrag]    Script Date: 24.06.2025 11:28:30 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[tb_Reparaturauftrag](
	[ReparaturAuftragID] [int] IDENTITY(1,1) NOT NULL,
	[Auftragsnummer] [char](5) NOT NULL,
	[KundenID] [int] NOT NULL,
	[PersonalID] [int] NOT NULL,
	[FahrradModelID] [int] NOT NULL,
	[StatusID] [tinyint] NOT NULL,
	[AnnahmeDatum] [date] NOT NULL,
 CONSTRAINT [PK_tb_Reparaturauftrag] PRIMARY KEY CLUSTERED 
(
	[ReparaturAuftragID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [FK_tb_Reparaturauftrag_tb_Fahrradmodelle] FOREIGN KEY([FahrradModelID])
REFERENCES [dbo].[tb_Fahrradmodelle] ([FahrradModelID])
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [FK_tb_Reparaturauftrag_tb_Fahrradmodelle]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [FK_tb_Reparaturauftrag_tb_Kunden] FOREIGN KEY([KundenID])
REFERENCES [dbo].[tb_Kunden] ([KundenID])
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [FK_tb_Reparaturauftrag_tb_Kunden]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [FK_tb_Reparaturauftrag_tb_Personal] FOREIGN KEY([PersonalID])
REFERENCES [dbo].[tb_Personal] ([PersonalID])
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [FK_tb_Reparaturauftrag_tb_Personal]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [FK_tb_Reparaturauftrag_tb_Status_Bearbeitung] FOREIGN KEY([StatusID])
REFERENCES [dbo].[tb_Status_Bearbeitung] ([StatusID])
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [FK_tb_Reparaturauftrag_tb_Status_Bearbeitung]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [CK_tb_Reparaturauftrag_AnDatum] CHECK  (([Annahmedatum]<=getdate()))
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [CK_tb_Reparaturauftrag_AnDatum]
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag]  WITH CHECK ADD  CONSTRAINT [CK_tb_Reparaturauftrag_Auftragsnummer] CHECK  ((len([Auftragsnummer])=(5)))
GO

ALTER TABLE [dbo].[tb_Reparaturauftrag] CHECK CONSTRAINT [CK_tb_Reparaturauftrag_Auftragsnummer]
GO


