USE [FahrradWerkstatt]
GO

SET ANSI_PADDING ON
GO

/****** Object:  Index [IX_tb_Reparaturauftrag_Auftragsnummer]    Script Date: 24.06.2025 11:30:21 ******/
CREATE UNIQUE NONCLUSTERED INDEX [IX_tb_Reparaturauftrag_Auftragsnummer] ON [dbo].[tb_Reparaturauftrag]
(
	[Auftragsnummer] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO


