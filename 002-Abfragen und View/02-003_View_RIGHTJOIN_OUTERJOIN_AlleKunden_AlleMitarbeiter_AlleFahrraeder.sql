USE [FahrradWerkstatt]
GO

/****** Object:  View [dbo].[03_View_AlleKunden_AlleMitarbeiter_AlleFahrraeder]    Script Date: 24.06.2025 13:39:00 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[03_View_AlleKunden_AlleMitarbeiter_AlleFahrraeder]
AS
SELECT        TOP (100) PERCENT r.Auftragsnummer, k.Kundennummer, k.Nachname AS KuNachname, k.Vorname AS KuName, dbo.tb_Fahrradmodelle.FahrradModell, dbo.tb_Personal.Nachname AS MiNachname, 
                         dbo.tb_Personal.Vorname AS MiVorname
FROM            dbo.tb_Reparaturauftrag AS r RIGHT OUTER JOIN
                         dbo.tb_Kunden AS k ON r.KundenID = k.KundenID FULL OUTER JOIN
                         dbo.tb_Personal ON r.PersonalID = dbo.tb_Personal.PersonalID FULL OUTER JOIN
                         dbo.tb_Fahrradmodelle ON r.FahrradModelID = dbo.tb_Fahrradmodelle.FahrradModelID
ORDER BY dbo.tb_Fahrradmodelle.FahrradModell
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane1', @value=N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[40] 4[20] 2[20] 3) )"
      End
      Begin PaneConfiguration = 1
         NumPanes = 3
         Configuration = "(H (1 [50] 4 [25] 3))"
      End
      Begin PaneConfiguration = 2
         NumPanes = 3
         Configuration = "(H (1 [50] 2 [25] 3))"
      End
      Begin PaneConfiguration = 3
         NumPanes = 3
         Configuration = "(H (4 [30] 2 [40] 3))"
      End
      Begin PaneConfiguration = 4
         NumPanes = 2
         Configuration = "(H (1 [56] 3))"
      End
      Begin PaneConfiguration = 5
         NumPanes = 2
         Configuration = "(H (2 [66] 3))"
      End
      Begin PaneConfiguration = 6
         NumPanes = 2
         Configuration = "(H (4 [50] 3))"
      End
      Begin PaneConfiguration = 7
         NumPanes = 1
         Configuration = "(V (3))"
      End
      Begin PaneConfiguration = 8
         NumPanes = 3
         Configuration = "(H (1[56] 4[18] 2) )"
      End
      Begin PaneConfiguration = 9
         NumPanes = 2
         Configuration = "(H (1 [75] 4))"
      End
      Begin PaneConfiguration = 10
         NumPanes = 2
         Configuration = "(H (1[66] 2) )"
      End
      Begin PaneConfiguration = 11
         NumPanes = 2
         Configuration = "(H (4 [60] 2))"
      End
      Begin PaneConfiguration = 12
         NumPanes = 1
         Configuration = "(H (1) )"
      End
      Begin PaneConfiguration = 13
         NumPanes = 1
         Configuration = "(V (4))"
      End
      Begin PaneConfiguration = 14
         NumPanes = 1
         Configuration = "(V (2))"
      End
      ActivePaneConfig = 0
   End
   Begin DiagramPane = 
      Begin Origin = 
         Top = 0
         Left = 0
      End
      Begin Tables = 
         Begin Table = "k"
            Begin Extent = 
               Top = 71
               Left = 114
               Bottom = 201
               Right = 290
            End
            DisplayFlags = 280
            TopColumn = 3
         End
         Begin Table = "r"
            Begin Extent = 
               Top = 40
               Left = 431
               Bottom = 170
               Right = 622
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Fahrradmodelle"
            Begin Extent = 
               Top = 235
               Left = 734
               Bottom = 331
               Right = 908
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Personal"
            Begin Extent = 
               Top = 15
               Left = 786
               Bottom = 145
               Right = 966
            End
            DisplayFlags = 280
            TopColumn = 1
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 9
         Width = 284
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      En' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'03_View_AlleKunden_AlleMitarbeiter_AlleFahrraeder'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane2', @value=N'd
   End
End
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'03_View_AlleKunden_AlleMitarbeiter_AlleFahrraeder'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=2 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'03_View_AlleKunden_AlleMitarbeiter_AlleFahrraeder'
GO


