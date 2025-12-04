USE [FahrradWerkstatt]
GO

ALTER TABLE [dbo].[tb_Personal]  WITH CHECK ADD  CONSTRAINT [CK_tb_Personal] CHECK  ((len([Personalnummer])=(5)))
GO

ALTER TABLE [dbo].[tb_Personal] CHECK CONSTRAINT [CK_tb_Personal]
GO


