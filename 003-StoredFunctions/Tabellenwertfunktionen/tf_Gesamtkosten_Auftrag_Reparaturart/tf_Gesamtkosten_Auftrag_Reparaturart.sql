USE [FahrradWerkstatt]
GO

/****** Object:  UserDefinedFunction [dbo].[tf_ProjektZeitBudget_Jahr_Monat]    Script Date: 24.06.2025 14:36:52 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- Author:		Francis Alpers 
-- Create date: 24.06.2025
-- Description:	Funktion bekommt als Eingabeparameter eine Auftragsnummer und gibt die Gesamtmaterial-, Gesamtpersonal-, die Totalkosten pro Reparaturart 
-- sowie den Abholtermin des Auftrags zurück.
-- =============================================
CREATE OR ALTER FUNCTION [dbo].[tf_Gesamtkosten_Auftrag_Reparaturart]
(	
	@Auftragsnummer nchar(5)
)
RETURNS TABLE 
AS
RETURN 
(
SELECT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum, dbo.tb_Kunden.Nachname AS KuNachname, dbo.tb_Personal.Nachname AS PersNachname, 
                  dbo.tb_Status_Bearbeitung.Bezeichnung AS Status
                  ,[dbo].[tb_Reparaturart].ReparaturArt
                  , SUM(dbo.tb_Material.Kosten) AS GesamtMaterialKosten
                  , ([dbo].[tb_Reparaturart].Arbeitsstunden*[dbo].[tb_Qualifikation].Stundensatz) AS GesamtPersonalKosten
                  , (([dbo].[tb_Reparaturart].Arbeitsstunden*[dbo].[tb_Qualifikation].Stundensatz) + SUM(dbo.tb_Material.Kosten))  AS Gesamtkosten
                  , [dbo].[sf_FahrradAbholTermin]([dbo].[tb_Reparaturauftrag].Auftragsnummer) AS Abholdatum
                  ----Hilfsspalten definieren
                  --,[dbo].[tb_Reparaturart].Arbeitsstunden
                  --,[dbo].[tb_Reparaturart].MinQualifikation
                  --,[dbo].[tb_Qualifikation].Stundensatz
FROM     dbo.tb_Reparaturauftrag INNER JOIN
                  dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                  dbo.tb_Reparaturart ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID = dbo.tb_Reparaturart.ReparaturArtID INNER JOIN
                  dbo.tb_ZuordnungReparaturartMaterial ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturartMaterial.ReparaturArtID INNER JOIN
                  dbo.tb_Material ON dbo.tb_ZuordnungReparaturartMaterial.MaterialID = dbo.tb_Material.MaterialID INNER JOIN
                  dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID INNER JOIN
                  dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                  dbo.tb_Kunden ON dbo.tb_Reparaturauftrag.KundenID = dbo.tb_Kunden.KundenID INNER JOIN
                  dbo.tb_Fahrradmodelle ON dbo.tb_Reparaturauftrag.FahrradModelID = dbo.tb_Fahrradmodelle.FahrradModelID INNER JOIN 
                  [dbo].[tb_Qualifikation] ON [dbo].[tb_Qualifikation].Qualifikation = [dbo].[tb_Reparaturart].MinQualifikation
WHERE Auftragsnummer = @Auftragsnummer -- Auftragsnummer eingeben
GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum, dbo.tb_Kunden.Nachname, dbo.tb_Personal.Nachname
        , dbo.tb_Status_Bearbeitung.Bezeichnung
        ,[dbo].[tb_Reparaturart].Arbeitsstunden
        ,[dbo].[tb_Reparaturart].MinQualifikation
        ,[dbo].[tb_Qualifikation].Stundensatz
        ,[dbo].[tb_Reparaturart].ReparaturArt
-- ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer
);
GO
