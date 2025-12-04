-- Für Auftrag a0001 erfüllt Mitarbeiter für Reparaturen die Mindestqualifikation
PRINT
[dbo].[sf_Test_Quali]('a0001')

-- Für Auftrag a0006 erfüllt Mitarbeiter für keine der Reparaturarten die Mindestqualifikation
PRINT 
[dbo].[sf_Test_Quali]('a0006')

-- Für Auftrag a0003 erfüllt Mitarbeiter für mindestens eine der Reparaturen die Mindestqualifikation nicht
PRINT 
[dbo].[sf_Test_Quali]('a0003')


-- Übersicht der Reparaturarten und Qualifikationen
SELECT [dbo].[tb_Reparaturauftrag].Auftragsnummer,
[dbo].[tb_Reparaturart].ReparaturArt,
--[dbo].[tb_Material].Material,
[dbo].[tb_Reparaturart].MinQualifikation,
[dbo].[tb_Personal].PersonalID,
[dbo].[tb_Personal].Nachname,
[dbo].[tb_Personal].Vorname,
[dbo].[tb_Qualifikation].Qualifikation,
--,[dbo].[tb_Qualifikation].Stundensatz
CASE 
	WHEN [dbo].[tb_Reparaturart].MinQualifikation <= [dbo].[tb_Qualifikation].Qualifikation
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
---- Materialien
--INNER JOIN [dbo].[tb_ZuordnungReparaturartMaterial]
--ON [dbo].[tb_ZuordnungReparaturartMaterial].ReparaturArtID = [dbo].[tb_Reparaturart].ReparaturArtID
--INNER JOIN [dbo].[tb_Material]
--ON [dbo].[tb_ZuordnungReparaturartMaterial].MaterialID = [dbo].[tb_Material].MaterialID
-- Kontrollabfrage nach Mindestqualifikation
-- WHERE [dbo].[tb_Reparaturart].MinQualifikation > [dbo].[tb_Personal].QualifikationID
GROUP BY [dbo].[tb_Reparaturauftrag].Auftragsnummer,
[dbo].[tb_Reparaturart].ReparaturArt,
[dbo].[tb_Personal].PersonalID,
[dbo].[tb_Personal].Nachname,
[dbo].[tb_Personal].Vorname,
[dbo].[tb_Qualifikation].Qualifikation,
[dbo].[tb_Reparaturart].MinQualifikation
ORDER BY Auftragsnummer, Vergleich;