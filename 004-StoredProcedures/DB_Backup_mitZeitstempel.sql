USE [FahrradWerkstatt]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Gruppe Fahrradwerkstatt
-- Create date: 20.06.2025
-- Description:	Funktion erstellt Backup der Datenbank Fahrradwerkstatt mit Zeitstempel in angegbenem Dateipfad.
-- =============================================
CREATE OR ALTER PROCEDURE [dbo].[sp_Backup_FahrradWerkstatt_mit_Zeitstempel] 
	-- Add the parameters for the stored procedure here

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	DECLARE @BackupFile NVARCHAR(MAX); -- file name
SET @BackupFile = 'C:\SQL-Kurs\000-DB-FahrradWerkstatt\BackUps\Fahrradwerkstatt' 
					  + FORMAT(GETDATE(), 'yyyyMMdd-HHmmssfff')
					  + '.bak'; 	

BACKUP DATABASE [FahrradWerkstatt] TO DISK = @BackupFile;

END
