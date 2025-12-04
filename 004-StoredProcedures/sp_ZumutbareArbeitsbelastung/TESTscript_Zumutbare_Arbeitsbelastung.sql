SELECT        COUNT(dbo.tb_Reparaturauftrag.Auftragsnummer) AS AnzahlAuftraege, dbo.tb_Personal.Personalnummer, dbo.tb_Personal.PersonalID
			FROM      dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
					WHERE        (dbo.tb_Status_Bearbeitung.Status <> 2)
					GROUP BY dbo.tb_Personal.Personalnummer,dbo.tb_Personal.PersonalID
			ORDER BY dbo.tb_Personal.Personalnummer


--- Der Auftrag ist bereits abgeschlossen: 
-- StatusID = 7: auftrag abgeschlossen
-- StatusID = 6: Auftrag in Bearbeitung
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0001',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =5,
	@StatusID =7,
	@AnnahmeDatum ='24.05.2025'


-- Auftragsnummer gibt es schon:
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0001',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =5,
	@StatusID =6,
	@AnnahmeDatum ='24.05.2025'


-- Auftragsnummer gibt es nicht aber Fahrradmodel auch nicht:
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0120',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =20,
	@StatusID =6,
	@AnnahmeDatum ='24.05.2025'

-- neuer Auftrag wird mit falschem Status angelegt 
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0120',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =10,
	@StatusID =7,
	@AnnahmeDatum ='24.05.2025'

-- Personal p001 soll ein neuer Auftrag zugewiesen werden
-- Anzahl der Auftraege ist kleiner als 3: Kein problem
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0120',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =10,
	@StatusID =6,
	@AnnahmeDatum ='24.05.2025'
-- -> p0001 hat jetzt drei Aufträge (siehe SELECT Befehl)

-- Wieder ein Auftrag fuer Personal p0001 
-- Anzahl der Auftraege ist groesser als 3, Stundenanzahl auch groesser als 15
SET LANGUAGE 'German' -- stellt richtiges Datumformat sicher
EXEC sp_ZumutbareArbeitsbelastung
	@Auftragsnummer ='a0121',
	@KundenID =  5,
	@PersonalID = 5, 
	@FahrradModelID =10,
	@StatusID = 6,
	@AnnahmeDatum ='24.05.2025'
-- -> p0001 kann kein weiterer Auftrag zugewiesen werden (arbeitet schon genug)

SELECT [dbo].[tb_Personal].PersonalID, SUM(dbo.tb_Reparaturart.Arbeitsstunden) AS GesamtArbeitsStunden
				FROM     dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID = dbo.tb_Reparaturart.ReparaturArtID INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID
					WHERE        (dbo.tb_Status_Bearbeitung.Status <> 2) AND dbo.tb_Personal.PersonalID  = 5
				GROUP BY [dbo].[tb_Personal].PersonalID, dbo.tb_Personal.Personalnummer

