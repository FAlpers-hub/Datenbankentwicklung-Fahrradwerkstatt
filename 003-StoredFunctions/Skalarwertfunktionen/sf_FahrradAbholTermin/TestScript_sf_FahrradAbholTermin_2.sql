SELECT   dbo.tb_Reparaturauftrag.Auftragsnummer, 
		SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtZeit, 
		dbo.tb_Reparaturauftrag.AnnahmeDatum,
			[dbo].[tb_Status_Bearbeitung].[Bezeichnung], 
			FORMAT(dbo.tb_Reparaturauftrag.AnnahmeDatum, 'D', 'de-de') AS WochenTag
			FROM          dbo.tb_Reparaturart INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt
						 ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID INNER JOIN
                         dbo.tb_Reparaturauftrag ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID
						 INNER JOIN dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
	WHERE dbo.tb_Status_Bearbeitung.Status <>2
	GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum,[dbo].[tb_Status_Bearbeitung].[Bezeichnung]


---Test 1: Abgabe nach Stunden am selben tag
--- Die Fahrradannahme war an einem Donnerstag
--- 28.09.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0002')

---Test 2: Abgabe nach Stunden am selben tag
--- Die Fahrradannahme war an einem Sonntag
--- 01.10.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0001')


---Test 3: Abgabe nach Stunden am selben tag
--- Die Fahrradannahme war an einem Freitag
--- 23.06.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0041')




---Test 4: Abgabe nach Stunden an einem anderen Tag
---Die Fahrradannahme war an einem Dienstag
--- 05.09.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0010')



---Test 5: Abgabe nach Stunden an einem anderen Tag
---Die Fahrradannahme war an einem Sonntag - Am Sonntag wird nicht gearbeitet das Fahrrad kann erst an einem Dienstag abgeholt werden
--- 13.08.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0020')


SELECT   dbo.tb_Reparaturauftrag.Auftragsnummer, 
		SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtZeit, 
		dbo.tb_Reparaturauftrag.AnnahmeDatum,
		[dbo].[sf_FahrradAbholTermin](dbo.tb_Reparaturauftrag.Auftragsnummer) AS AbgabeDatum,
			[dbo].[tb_Status_Bearbeitung].[Bezeichnung]
			FROM          dbo.tb_Reparaturart INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt
						 ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID INNER JOIN
                         dbo.tb_Reparaturauftrag ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID
						 INNER JOIN dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
	WHERE dbo.tb_Status_Bearbeitung.Status <>2 
	GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum,[dbo].[tb_Status_Bearbeitung].[Bezeichnung]
