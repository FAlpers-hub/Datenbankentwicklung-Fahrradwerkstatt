USE FahrradWerkstatt
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		FahrradWerkstatt Gruppe
-- Create date: 25.06.2025
-- Description:	Dieser Trigger ueberwacht, dass in der Zuordnungstabelle keine Reparatur zugeordnet wird, die der mindest qualifikation des 
-- ueber den Auftrag zugewiesenen Mitarbeiters ueberschreitet
-- =============================================

CREATE OR ALTER TRIGGER [dbo].[tr_chk_QualifikationsZuordnung] -- Name des Triggers
	ON [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt] -- welche Tabelle oder Sicht soll überwacht werden
	FOR INSERT    -- welches Ereignis (INSERT -und AFTER INSERT-, UPDATE oder DELETE)
				 
AS 
BEGIN
	SET NOCOUNT ON;
	DECLARE @MinQualifikation tinyint;
	DECLARE @QualifikationMa tinyint;

	SET @MinQualifikation  = (SELECT   dbo.tb_Reparaturart.MinQualifikation
			FROM  inserted INNER JOIN
                  dbo.tb_Reparaturart ON inserted.ReparaturArtID = dbo.tb_Reparaturart.ReparaturArtID)
	

	SET @QualifikationMa = (SELECT  dbo.tb_Qualifikation.Qualifikation
				FROM	 inserted INNER JOIN
                         dbo.tb_Reparaturauftrag ON inserted.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID)

	IF @MinQualifikation  > @QualifikationMa
		THROW  50002, 'Der zugewiesene Mitarbeiter ist nicht qualifiziert genug',1


	-- Trigger Meldung: Geht nicht abbruch (rollback?)

END
