-- Test Prozedur sp_Korrektur_PersonalQuali
------------------------------------------------
DECLARE @Update AS bit
DECLARE @Feedback AS nvarchar(50)
------------------------------------------------
--EXEC [dbo].[sp_KorrekturPersonalQuali]'a8765',@Update OUTPUT, @Feedback OUTPUT -- Auftrag existiert nicht (Update = 0, keine Änderung)
--EXEC [dbo].[sp_KorrekturPersonalQuali]'a0006',@Update OUTPUT, @Feedback OUTPUT -- Projekt ist bereits abgeschlossen (Update = 0, keine Änderung)
--EXEC [dbo].[sp_KorrekturPersonalQuali]'a0001',@Update OUTPUT, @Feedback OUTPUT -- Mitarbeiter erfüllt Mindestqualifikation (Update = 0, keine Änderung)
--EXEC [dbo].[sp_KorrekturPersonalQuali]'a0032',@Update OUTPUT, @Feedback OUTPUT -- Mitarbeiter erfüllt Mindestqualifikation nicht, gib Liste mit passenden MA zurück

------------------------------------------------------------------------------------
-- Prüfung der Funktion um Mitarbeiterqualikation abzufragen
--	 Declare the return variable here
--	DECLARE @Ergebnis bit

--	 Weist einen Wert zu je nachdem, ob MinQualifikation höher oder kleiner ist
--	SET @Ergebnis = 
--	(SELECT
--CASE 
--	WHEN MAX([dbo].[tb_Reparaturart].MinQualifikation) <= [dbo].[tb_Qualifikation].Qualifikation
--		THEN 1
--	ELSE 0
--	END
--	AS Vergleich
--FROM tb_Reparaturauftrag
-- Personalqualifikation
--	INNER JOIN [dbo].[tb_Personal]
--		ON [dbo].[tb_Reparaturauftrag].PersonalID = [dbo].[tb_Personal].PersonalID
--	INNER JOIN [dbo].[tb_Qualifikation]
--		ON [dbo].[tb_Personal].QualifikationID = [dbo].[tb_Qualifikation].QualifikationID
--	 Reparaturart
--	INNER JOIN [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
--		ON [dbo].[tb_Reparaturauftrag].ReparaturAuftragID = [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturAuftragID
--	INNER JOIN [dbo].[tb_Reparaturart]
--		ON [dbo].[tb_Reparaturart].ReparaturArtID = [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ReparaturArtID

--WHERE Auftragsnummer = 'a0007'
--GROUP BY [dbo].[tb_Reparaturauftrag].Auftragsnummer
--	, [dbo].[tb_Qualifikation].Qualifikation
--	);

--	 Return the result of the function
--	PRINT @Ergebnis;