USE [FahrradWerkstatt]
GO

/****** Object:  UserDefinedFunction [dbo].[sf_IstMaAusPrAbt]    Script Date: 25.06.2025 09:09:08 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Gruppe Fahrradwerkstatt
-- Create date: 25.06.2025
-- Description:	Funktion bekommt als Eingabeparameter eine Auftragsnummer und gibt einen Wert 0/1 zurück, 
-- ob die Qualifikation des zugeordneteten Mitarbeiters der Mindestqualifikation des Reparaturauftrags entspricht. 
-- =============================================
CREATE OR ALTER FUNCTION [dbo].[sf_Test_Quali]  
(
	@Auftragsnummer char(5)
)
RETURNS bit
AS
BEGIN
	-- Declare the return variable here
	DECLARE @Ergebnis bit

	-- Weist einen Wert zu je nachdem, ob MinQualifikation höher oder kleiner ist
	SET @Ergebnis = 
	(SELECT
CASE 
	WHEN MAX([dbo].[tb_Reparaturart].MinQualifikation) <= [dbo].[tb_Qualifikation].Qualifikation
		THEN 1
	ELSE 0
	END
	AS Vergleich
FROM tb_Reparaturauftrag
-- Personalqualifikation
	INNER JOIN [dbo].[tb_Personal]
		ON [dbo].[tb_Reparaturauftrag].PersonalID = [dbo].[tb_Personal].PersonalID
	INNER JOIN [dbo].[tb_Qualifikation]
		ON [dbo].[tb_Personal].QualifikationID = [dbo].[tb_Qualifikation].QualifikationID
	-- Reparaturart
	INNER JOIN [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
		ON [dbo].[tb_Reparaturauftrag].ReparaturAuftragID = [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturAuftragID
	INNER JOIN [dbo].[tb_Reparaturart]
		ON [dbo].[tb_Reparaturart].ReparaturArtID = [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturArtID

WHERE Auftragsnummer = @Auftragsnummer
GROUP BY [dbo].[tb_Reparaturauftrag].Auftragsnummer
	, [dbo].[tb_Qualifikation].Qualifikation
	);

	-- Return the result of the function
	RETURN @Ergebnis;
END
GO


