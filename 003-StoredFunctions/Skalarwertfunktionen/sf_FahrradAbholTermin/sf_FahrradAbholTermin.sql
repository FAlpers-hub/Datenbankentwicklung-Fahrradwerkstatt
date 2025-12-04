USE FahrradWerkstatt
GO 
-- ================================================
-- Template generated from Template Explorer using:
-- Create Scalar Function (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the function.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Jan-Markus Homberger
-- Create date: 24.06.2025
-- Description:	Funktion berechnet den fruehsten Abholtermin (Datum) per ReparaturAuftrag, basierend auf das Abgabedatum und die Gesamtzeit der Reparaturen
-- Wenn Auftrag abgeschlossen ist, dann gibt die funktion einen Null wert wieder
-- =============================================
CREATE OR ALTER FUNCTION sf_FahrradAbholTermin
(
	-- Add the parameters for the function here
	@Auftragsnummer CHAR(5)
)
RETURNS date
--RETURNS decimal(4,1)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @Abholtermin DATE;
	DECLARE @GesamtZeit decimal(4,1); 

	SET @GesamtZeit = (SELECT   SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtZeit
			FROM          dbo.tb_Reparaturart INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt
						 ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID INNER JOIN
                         dbo.tb_Reparaturauftrag ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID
						 INNER JOIN dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
	WHERE dbo.tb_Reparaturauftrag.Auftragsnummer = @Auftragsnummer AND dbo.tb_Status_Bearbeitung.Status <>2
	GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum
	)



	
	--SELECT SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtZeit, dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum
	--	FROM         dbo.tb_Reparaturart INNER JOIN
 --                       dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID INNER JOIN
 --                       dbo.tb_Reparaturauftrag ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID
	--	GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum
	--	ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer
	SET @Abholtermin = (SELECT [AnnahmeDatum]
					FROM [FahrradWerkstatt].[dbo].[tb_Reparaturauftrag]
					WHERE dbo.tb_Reparaturauftrag.Auftragsnummer = @Auftragsnummer
					)
	IF @GesamtZeit > =8 
			SET @Abholtermin = DATEADD(day, FLOOR(@GesamtZeit/8), @Abholtermin)

	
	--Todo: 
	--- Check wochentag
	---
	
	-- Return the result of the function
	RETURN @Abholtermin

END
GO

