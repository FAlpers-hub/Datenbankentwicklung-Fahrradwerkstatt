-- Test für sf_FahrradFertig

PRINT
[dbo].[sf_FahrradFertig](5) -- StatusID 5 "noch nicht angefangen" -> 1: Fahrrad nicht fertig

PRINT
[dbo].[sf_FahrradFertig](6) -- StatusID 6 "in Bearbeitung" -> 1: Fahrrad nicht fertig

PRINT
[dbo].[sf_FahrradFertig](7) -- StatusID 7 "abgeschlossen" -> 0: Fahrrad fertig