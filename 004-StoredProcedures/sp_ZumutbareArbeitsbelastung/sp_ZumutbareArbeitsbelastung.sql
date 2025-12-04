USE FahrradWerkstatt
GO
-- ================================================
-- Template generated from Template Explorer using:
-- Create Procedure (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the procedure.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Fahrrad Werkstatt Gruppe
-- Create date: 25.06.2025
-- Description:	Prueft die Arbeitszeiten und Anzahl der Auftraege. Ein neuer Auftrag wird immer angelegt wenn die Anzahl der Auftraege kleiner als 3 ist
-- so fern die bisherige Arbeitszeit kleiner als 15 h ist. 
-- Wenn ein Mitarbeiter zugewiesen wird sollte der Auftrag nicht abgeschlossen sein
-- =============================================
CREATE OR ALTER PROCEDURE sp_ZumutbareArbeitsbelastung 
	-- Add the parameters for the stored procedure here
	@Auftragsnummer CHAR(5),
	@KundenID int,
	@PersonalID int, 
	@FahrradModelID int,
	@StatusID tinyint,
	@AnnahmeDatum date 

AS
BEGIN
	SET NOCOUNT ON;
	--TODO check: Status sollte nicht abgeschlossen sein 
	-- Was ist mit der Auftragsnummer? 
	-- Vielleicht checken ob ein Fahrradmodell null wert hat
	-- Mitarbeiter existiert? - eventuell geht das ueber keine Null werte auch. 
	DECLARE @AuftragsAnzahl tinyint; 
	DECLARE @StundenAnzahl tinyint;


	--Selektiere anzahl der Auftraege und stunden der mitarbeiter:
	SET @AuftragsAnzahl = (SELECT    COUNT(dbo.tb_Reparaturauftrag.Auftragsnummer) AS AnzahlAuftraege
					FROM dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
			WHERE		(dbo.tb_Status_Bearbeitung.Status <> 2) AND dbo.tb_Personal.PersonalID  = @PersonalID)

	SET @StundenAnzahl =(SELECT SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtArbeitsStunden
				FROM     dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID = dbo.tb_Reparaturart.ReparaturArtID INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
					WHERE        (dbo.tb_Status_Bearbeitung.Status <> 2) AND dbo.tb_Personal.PersonalID  = @PersonalID
				GROUP BY dbo.tb_Personal.Personalnummer)


	IF [dbo].[sf_FahrradFertig](@StatusID) = 0
	BEGIN
		THROW 50001, 'Man kann einen neuen Auftrag nicht direkt abschliessen', 1;
	END
	ELSE
	BEGIN
		IF @AuftragsAnzahl <= 2
		BEGIN
			INSERT INTO [dbo].[tb_Reparaturauftrag]
					([Auftragsnummer], [KundenID], [PersonalID], [FahrradModelID], [StatusID],[AnnahmeDatum])
			VALUES (@Auftragsnummer, @KundenID, @PersonalID, @FahrradModelID, @StatusID,@AnnahmeDatum);
		END
		ELSE IF @AuftragsAnzahl > 2
		BEGIN
			IF @StundenAnzahl < 15
			BEGIN
				INSERT INTO [dbo].[tb_Reparaturauftrag]
					([Auftragsnummer], [KundenID], [PersonalID], [FahrradModelID], [StatusID],[AnnahmeDatum])
				VALUES (@Auftragsnummer, @KundenID, @PersonalID, @FahrradModelID, @StatusID,@AnnahmeDatum);
			END
			ELSE
				THROW 50002, 'Dieser Mitarbeiter hat bereits zu viele Auftraege und Arbeitsstunden bitte schonen!', 1;
		END
	END


	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	

 
	
END
GO
