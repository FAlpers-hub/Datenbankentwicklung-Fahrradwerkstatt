USE [FahrradWerkstatt]
GO

/****** Object:  StoredProcedure [dbo].[sp_AddProjektZeitBudget]    Script Date: 25.06.2025 10:21:56 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Gruppe Fahrradwerkstatt
-- Create date: 25.06.2025
-- Description:	Prozedur prüft, ob bei dem eingegebenen Auftrag der zugeordnete Mitarbeiter für alle benötigten Reparaturen die Mindestqualifikation aufweist
-- und weist, falls nicht,  zufällig eine PersonalID zu, die passt 
-- =============================================
CREATE OR ALTER PROCEDURE [dbo].[sp_KorrekturPersonalQuali]
	@Auftragsnummer nchar(5),
	-----
	@Update bit OUTPUT, -- Rückmeldung, ob Prozedur Einträge geändert hat (1) oder nicht (0)
	@Feedback NVARCHAR(MAX) OUTPUT -- Fehlermeldungen etc.
AS
BEGIN
    -------------------------------
    -- Hilfsvariable deklarieren
    DECLARE @Check_var AS bit; --Prüfvariable
    -------------------------------

    SET NOCOUNT ON;

    BEGIN TRY
        -- Prüft, ob Auftragsnummer existiert
        SET @Check_var = (
            SELECT CASE
                WHEN EXISTS (
                    SELECT [dbo].[tb_Reparaturauftrag].Auftragsnummer
                    FROM [dbo].[tb_Reparaturauftrag]
                    WHERE Auftragsnummer = @Auftragsnummer
                ) THEN 1
                ELSE 0
            END
        );

        IF @Check_var = 0
            THROW 50001, 'Der eingegebene Auftrag existiert nicht', 1;

        -- Prüft, ob Auftrag bereits abgeschlossen ist
        SET @Check_var = (
            SELECT CASE
                WHEN (
                    SELECT [dbo].[tb_Status_Bearbeitung].Status
                    FROM [dbo].[tb_Status_Bearbeitung]
                    INNER JOIN [dbo].[tb_Reparaturauftrag]
                    ON [dbo].[tb_Reparaturauftrag].StatusID = [dbo].[tb_Status_Bearbeitung].StatusID
                    WHERE Auftragsnummer = @Auftragsnummer
                ) = 2 THEN 0 -- Status 2 = Projekt ist schon abgeschlossen
                ELSE 1
            END
        );

        IF @Check_var = 0
            THROW 50001, 'Der Auftrag ist bereits abgeschlossen', 1;

        -- Prüft, ob der zugewiesene Mitarbeiter die notwendige Qualifikation für alle Reparaturen hat
        SET @Check_var = (
            SELECT CASE
                WHEN [dbo].[sf_Test_Quali](@Auftragsnummer) = 0 THEN 0
                ELSE 1
            END
        );

        -- Prozedur korrigiert, falls Mindestqualifikation nicht erfüllt
        IF @Check_var = 0
        BEGIN
            DECLARE @PersonalID tinyint;
            SET @PersonalID = 
            (SELECT PersonalID 
            FROM [dbo].[tb_Reparaturauftrag]
            WHERE Auftragsnummer = @Auftragsnummer
            );
            PRINT 'Der Mitarbeiter mit der PersonalID ' + CONVERT(nvarchar,@PersonalID) + ' weist nicht die erforderliche Qualifikation für alle Reparaturen an diesem Auftrag auf.' + CHAR(10) 
            + 'Bitte anderen Mitarbeiter mit ausreichender Qualifikation aus folgender Liste zuweisen!';

            DECLARE @MinQuali_Auftrag AS tinyint;
            DECLARE @valid_Personal TABLE (
                PersonalID INT,
                Nachname NVARCHAR(50),
                Vorname NVARCHAR(50),
                Qualifikation tinyint
            );

            -- Mindestqualifikation pro Auftrag ermitteln
            SET @MinQuali_Auftrag = (
                SELECT MAX([dbo].[tb_Reparaturart].MinQualifikation)
                FROM [dbo].[tb_Reparaturart]
                INNER JOIN [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
                ON [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturArtID = [dbo].[tb_Reparaturart].ReparaturArtID
                INNER JOIN [dbo].[tb_Reparaturauftrag]
                ON [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturAuftragID = [dbo].[tb_Reparaturauftrag].ReparaturAuftragID
                WHERE Auftragsnummer = @Auftragsnummer
            );

            -- Mitarbeiter mit Mindestqualifikation auswählen
            INSERT INTO @valid_Personal (PersonalID, Nachname, Vorname, Qualifikation)
            SELECT [dbo].[tb_Personal].PersonalID, [dbo].[tb_Personal].Nachname, [dbo].[tb_Personal].Vorname, 
                   [dbo].[tb_Qualifikation].Qualifikation
                FROM [dbo].[tb_Personal]
                INNER JOIN [dbo].[tb_Qualifikation]
                    ON [dbo].[tb_Qualifikation].QualifikationID = [dbo].[tb_Personal].QualifikationID
                WHERE [dbo].[tb_Qualifikation].Qualifikation >= @MinQuali_Auftrag

            --SELECT * FROM @valid_Personal
            --ORDER BY Qualifikation DESC, PersonalID

            -- zufällige PersonalID aus der Liste der gültigen Mitarbeiter zuweisen
            DECLARE @RandomPersonalID tinyint;
            SET @RandomPersonalID = (
                SELECT TOP 1 PersonalID
                FROM @valid_Personal
                ORDER BY NEWID() -- ordnet die Reihen vor der Auswahl zufällig an
            );

            UPDATE [dbo].[tb_Reparaturauftrag]
            SET PersonalID = @RandomPersonalID
            WHERE Auftragsnummer = @Auftragsnummer

        END
        ELSE IF @Check_var = 1
        BEGIN
            PRINT 'Der Mitarbeiter mit der PersonalID ' + CONVERT(varchar,@PersonalID) +'erfüllt die Mindestqualifikation, keine Änderung notwendig.';
        END
        IF @Check_var = 0
        BEGIN 
            SET @Update = 1;
            SET @Feedback = 'Auftrag ' + @Auftragsnummer + ' wurde der Mitarbeiter mit der PersonalID ' + CONVERT(varchar,@RandomPersonalID) + ' zugewiesen';
        END
    END TRY
    BEGIN CATCH
        SET @Update = 0;
        SET @Feedback = ERROR_MESSAGE() + CHAR(10) -- Zeilenumbruch
            + 'Fehler Nr. ' + CONVERT(varchar, ERROR_NUMBER()) + CHAR(10)
            + 'Prozedur: ' + ERROR_PROCEDURE() + CHAR(10)
            + 'Zeile Nr.: ' + CONVERT(varchar, ERROR_LINE());
    END CATCH
PRINT @Update
PRINT @Feedback
END
GO