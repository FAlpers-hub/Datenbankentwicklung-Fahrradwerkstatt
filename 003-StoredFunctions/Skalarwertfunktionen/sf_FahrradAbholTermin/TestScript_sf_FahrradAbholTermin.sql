SELECT   dbo.tb_Reparaturauftrag.Auftragsnummer, 
		SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtZeit, 
		dbo.tb_Reparaturauftrag.AnnahmeDatum,
			[dbo].[tb_Status_Bearbeitung].[Bezeichnung]
			FROM          dbo.tb_Reparaturart INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt
						 ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID INNER JOIN
                         dbo.tb_Reparaturauftrag ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID = dbo.tb_Reparaturauftrag.ReparaturAuftragID
						 INNER JOIN dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
	WHERE dbo.tb_Status_Bearbeitung.Status <>2
	AND Auftragsnummer IN ('a0001','a0010')
	GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum,[dbo].[tb_Status_Bearbeitung].[Bezeichnung]



---Test 1: Abgabe am selben tag
--- 10.01.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0001')



---Test 2: Abgabe an anderem Tag
--- 06.09.2023
PRINT [dbo].[sf_FahrradAbholTermin]('a0010')
