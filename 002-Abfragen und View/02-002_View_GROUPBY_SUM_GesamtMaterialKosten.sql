USE [FahrradWerkstatt]
GO

/****** Object:  View [dbo].[02_View_GroupBy_Sum_MaterialKosten]    Script Date: 24.06.2025 13:38:35 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[02_View_GroupBy_Sum_MaterialKosten]
AS
SELECT        TOP (100) PERCENT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum, dbo.tb_Kunden.Nachname AS KuNachname, dbo.tb_Personal.Nachname AS PersNachname, 
                         dbo.tb_Status_Bearbeitung.Bezeichnung AS Status, SUM(dbo.tb_Material.Kosten) AS GesamtMaterialKosten
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID = dbo.tb_Reparaturart.ReparaturArtID INNER JOIN
                         dbo.tb_ZuordnungReparaturartMaterial ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturartMaterial.ReparaturArtID INNER JOIN
                         dbo.tb_Material ON dbo.tb_ZuordnungReparaturartMaterial.MaterialID = dbo.tb_Material.MaterialID INNER JOIN
                         dbo.tb_Status_Bearbeitung ON dbo.tb_Reparaturauftrag.StatusID = dbo.tb_Status_Bearbeitung.StatusID INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Kunden ON dbo.tb_Reparaturauftrag.KundenID = dbo.tb_Kunden.KundenID INNER JOIN
                         dbo.tb_Fahrradmodelle ON dbo.tb_Reparaturauftrag.FahrradModelID = dbo.tb_Fahrradmodelle.FahrradModelID
GROUP BY dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturauftrag.AnnahmeDatum, dbo.tb_Kunden.Nachname, dbo.tb_Personal.Nachname, dbo.tb_Status_Bearbeitung.Bezeichnung
ORDER BY dbo.tb_Reparaturauftrag.Auftragsnummer
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane1', @value=N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[49] 4[12] 2[20] 3) )"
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
         Begin Table = "tb_Reparaturauftrag"
            Begin Extent = 
               Top = 104
               Left = 257
               Bottom = 234
               Right = 448
            End
            DisplayFlags = 280
            TopColumn = 3
         End
         Begin Table = "tb_ZuordnungReparaturAuftrag_ReparaturArt"
            Begin Extent = 
               Top = 1
               Left = 495
               Bottom = 114
               Right = 686
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Reparaturart"
            Begin Extent = 
               Top = 2
               Left = 712
               Bottom = 132
               Right = 890
            End
            DisplayFlags = 280
            TopColumn = 1
         End
         Begin Table = "tb_ZuordnungReparaturartMaterial"
            Begin Extent = 
               Top = 7
               Left = 946
               Bottom = 120
               Right = 1203
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Material"
            Begin Extent = 
               Top = 164
               Left = 1230
               Bottom = 294
               Right = 1408
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Status_Bearbeitung"
            Begin Extent = 
               Top = 297
               Left = 30
               Bottom = 408
               Right = 197
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Personal"
            Begin Extent = 
               Top = 0
               Left = 23
    ' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'02_View_GroupBy_Sum_MaterialKosten'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane2', @value=N'           Bottom = 130
               Right = 203
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Kunden"
            Begin Extent = 
               Top = 198
               Left = 591
               Bottom = 328
               Right = 767
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Fahrradmodelle"
            Begin Extent = 
               Top = 143
               Left = 25
               Bottom = 239
               Right = 199
            End
            DisplayFlags = 280
            TopColumn = 0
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
         Width = 1560
         Width = 1515
         Width = 2040
         Width = 1395
         Width = 2370
         Width = 1530
         Width = 1500
         Width = 2370
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 12
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1635
         GroupBy = 1545
         Filter = 615
         Or = 750
         Or = 1350
         Or = 1350
      End
   End
End
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'02_View_GroupBy_Sum_MaterialKosten'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=2 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'02_View_GroupBy_Sum_MaterialKosten'
GO


