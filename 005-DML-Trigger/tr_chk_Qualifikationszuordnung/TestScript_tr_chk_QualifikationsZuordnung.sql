---TestScript für Trigger tr_chk_Qualifikationszuordnung
---------------------------------------------------------------------------
-- Übersicht MinQualifikation vs. Qualifikation des aktuell zugeordneten Mitarbeiters pro Reparaturart
SELECT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturart.ReparaturArt, dbo.tb_Reparaturart.MinQualifikation, dbo.tb_Personal.PersonalID, dbo.tb_Personal.Nachname, dbo.tb_Personal.Vorname, 
                         dbo.tb_Qualifikation.Qualifikation, dbo.tb_Reparaturauftrag.ReparaturAuftragID, dbo.tb_Reparaturart.ReparaturArtID
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID 
ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer

------------------------------------------------------------------------------------------------------
--einem Reparaturauftrag soll eine weitere Reparaturart hinzugefügt werden
--dem Auftrag mit ID 5 soll die Reparaturart Tretlager wechseln (ID 16) hinzugefügt werden
--aktueller Mitarbeiter Gabi Kicher hat allerdings nur Qualifikation 1, Tretlager wechseln braucht aber Qualifikation 3
--Trigger verhindert Dateneingabe
INSERT INTO [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
	([ReparaturAuftragID],[ReparaturArtID])
VALUES(5,16);

--für den Auftrag 5 wurde also keine neue Reparaturart hinzugefügt
SELECT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturart.ReparaturArt, dbo.tb_Reparaturart.MinQualifikation, dbo.tb_Personal.PersonalID, dbo.tb_Personal.Nachname, dbo.tb_Personal.Vorname, 
                         dbo.tb_Qualifikation.Qualifikation, dbo.tb_Reparaturauftrag.ReparaturAuftragID, dbo.tb_Reparaturart.ReparaturArtID, [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ZuordnungID
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID
						 WHERE dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID =5
ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer


--Mitarbeiter Gabi Kicher mit Qualifikation 1 soll die Bremsen einstellen mit Qualifikation 1
INSERT INTO [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
	([ReparaturAuftragID],[ReparaturArtID])
VALUES(5,1);

--neue Reparaturart wurde hinzugefügt
SELECT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturart.ReparaturArt, dbo.tb_Reparaturart.MinQualifikation, dbo.tb_Personal.PersonalID, dbo.tb_Personal.Nachname, dbo.tb_Personal.Vorname, 
                         dbo.tb_Qualifikation.Qualifikation, dbo.tb_Reparaturauftrag.ReparaturAuftragID, dbo.tb_Reparaturart.ReparaturArtID
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID
						 WHERE dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID =5
ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer


--Mitarbeiter Erika Schmunzel mit Qualifikation 3 (AuftragID 4) soll Bremsen einstellen (Quali 1), Gepäckträger anbringen (Quali 2) und Tretlager wechseln (Quali 3)
-- Bremsen einstellen
INSERT INTO [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
	([ReparaturAuftragID],[ReparaturArtID])
VALUES(4,1);

--Gepäckträger anbringen
INSERT INTO [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
	([ReparaturAuftragID],[ReparaturArtID])
VALUES(4,13);

--Tretlager wechseln
INSERT INTO [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt]
	([ReparaturAuftragID],[ReparaturArtID])
VALUES(4,16);

--jetzt wurden alle Reparaturarten dem Auftrag hinzugefügt, da Mitarbeiter mit höchster Qualifikation alles machen können
SELECT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturart.ReparaturArt, dbo.tb_Reparaturart.MinQualifikation, dbo.tb_Personal.PersonalID, dbo.tb_Personal.Nachname, dbo.tb_Personal.Vorname, 
                         dbo.tb_Qualifikation.Qualifikation, dbo.tb_Reparaturauftrag.ReparaturAuftragID, dbo.tb_Reparaturart.ReparaturArtID, [dbo].[tb_ZuordnungReparaturAuftrag_ReparaturArt].ZuordnungID
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID
						 WHERE dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID =4
ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer								