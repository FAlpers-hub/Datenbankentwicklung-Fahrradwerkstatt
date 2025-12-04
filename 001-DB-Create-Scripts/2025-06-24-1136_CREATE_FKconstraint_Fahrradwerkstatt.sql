USE [FahrradWerkstatt]
GO

ALTER TABLE [dbo].[tb_Reparaturart]  WITH CHECK ADD  CONSTRAINT [FK_tb_Reparaturart_tb_Qualifikation] FOREIGN KEY([MinQualifikation])
REFERENCES [dbo].[tb_Qualifikation] ([QualifikationID])
GO

ALTER TABLE [dbo].[tb_Reparaturart] CHECK CONSTRAINT [FK_tb_Reparaturart_tb_Qualifikation]
GO


