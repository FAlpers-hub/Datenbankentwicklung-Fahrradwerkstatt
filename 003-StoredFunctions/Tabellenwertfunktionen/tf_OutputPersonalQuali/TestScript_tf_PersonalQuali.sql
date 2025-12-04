-- Test Prozedur sp_Korrektur_PersonalQuali
------------------------------------------------
[dbo].[sp_OutputPersonalQuali]'a8765' -- Auftrag existiert nicht
[dbo].[sp_OutputPersonalQuali]'a0006' -- Projekt ist bereits abgeschlossen
[dbo].[sp_OutputPersonalQuali]'a0001' -- Mitarbeiter erfüllt Mindestqualifikation
[dbo].[sp_OutputPersonalQuali]'a0032' -- Mitarbeiter erfüllt Mindestqualifikation nicht, gib Liste mit passenden MA zurück
--------------------------------------------------------------------------
DECLARE @Check_var AS bit
		-- Check Auftrag existiert? 
		SET @Check_var = (
			SELECT CASE 
				WHEN EXISTS (
					SELECT [dbo].[tb_Reparaturauftrag].Auftragsnummer
					FROM [dbo].[tb_Reparaturauftrag]
					WHERE Auftragsnummer = 'a5647' -- Auftrag existiert nicht
				) THEN 1
				ELSE 0
			END
		);

IF @Check_var = 0
    THROW 50001, 'Der eingegebene Auftrag existiert nicht', 1;

PRINT @Check_var

		-- Check Auftrag abgeschlossen? 
DECLARE @Check_var AS bit
SET @Check_var = (
    SELECT CASE 
        WHEN (
            SELECT [dbo].[tb_Status_Bearbeitung].Status
            FROM [dbo].[tb_Status_Bearbeitung]
            INNER JOIN [dbo].[tb_Reparaturauftrag]
            ON [dbo].[tb_Reparaturauftrag].StatusID = [dbo].[tb_Status_Bearbeitung].StatusID
            WHERE Auftragsnummer = 'a0006' -- Projekt a0006 ist bereits abgeschlossen
        ) = 2 THEN 0
        ELSE 1
    END
);

IF @Check_var = 0
    THROW 50001, 'Der Auftrag ist bereits abgeschlossen', 1;
PRINT @Check_var

		-- Check erforderliche Mindestqualifikation? 
DECLARE @Check_var AS bit;
SET @Check_var = (
	SELECT CASE 
		WHEN [dbo].[sf_Test_Quali]('a0001') = 0 THEN 0 -- bei Auftraf a0003 erfüllt der MA nicht die Mindestqualifikation
		ELSE 1
	END
);
IF @Check_var = 0
	PRINT 'Der Mitarbeiter weist nicht die erforderliche Qualifikationen für alle Reparaturen an diesem Auftrag auf. Bitte anderen Mitarbeiter zuweisen!'
PRINT @Check_var

-- Mindestqualifikation pro Auftrag ermitteln
DECLARE @MinQuali_Auftrag AS tinyint
SET @MinQuali_Auftrag = (
SELECT MAX([dbo].[tb_Reparaturart].MinQualifikation)
	FROM [dbo].[tb_Reparaturart]
		INNER JOIN [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
			ON [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturArtID = [dbo].[tb_Reparaturart].ReparaturArtID
		INNER JOIN [dbo].[tb_Reparaturauftrag]
			ON [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturAuftragID = [dbo].[tb_Reparaturauftrag].ReparaturAuftragID
	WHERE Auftragsnummer = 'a0001'
	);

-- Mitarbeiter mit Mindestqualifikation auswählen
DECLARE @valid_Personal TABLE (
    PersonalID INT,
    Nachname NVARCHAR(50),
    Vorname NVARCHAR(50)
);

INSERT INTO @valid_Personal (PersonalID, Nachname, Vorname)
SELECT [dbo].[tb_Personal].PersonalID, [dbo].[tb_Personal].Nachname, [dbo].[tb_Personal].Vorname
FROM [dbo].[tb_Personal]
INNER JOIN [dbo].[tb_Qualifikation]
ON [dbo].[tb_Qualifikation].QualifikationID = [dbo].[tb_Personal].QualifikationID
WHERE [dbo].[tb_Qualifikation].Qualifikation >= @MinQuali_Auftrag;

-- zulässige Mitarbeiter anzeigen
SELECT * FROM @valid_Personal;