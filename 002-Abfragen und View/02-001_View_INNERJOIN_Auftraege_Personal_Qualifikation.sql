USE [FahrradWerkstatt]
GO

/****** Object:  View [dbo].[01_View_Auftraege_Personal_Qualifikation]    Script Date: 24.06.2025 13:37:29 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[01_View_Auftraege_Personal_Qualifikation]
AS
SELECT        TOP (100) PERCENT dbo.tb_Reparaturauftrag.Auftragsnummer, dbo.tb_Reparaturart.ReparaturArt, dbo.tb_Reparaturart.MinQualifikation, dbo.tb_Personal.PersonalID, dbo.tb_Personal.Nachname, dbo.tb_Personal.Vorname, 
                         dbo.tb_Qualifikation.Qualifikation
FROM            dbo.tb_Reparaturauftrag INNER JOIN
                         dbo.tb_Personal ON dbo.tb_Reparaturauftrag.PersonalID = dbo.tb_Personal.PersonalID INNER JOIN
                         dbo.tb_Qualifikation ON dbo.tb_Personal.QualifikationID = dbo.tb_Qualifikation.QualifikationID INNER JOIN
                         dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt ON dbo.tb_Reparaturauftrag.ReparaturAuftragID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturAuftragID INNER JOIN
                         dbo.tb_Reparaturart ON dbo.tb_Reparaturart.ReparaturArtID = dbo.tb_ZuordnungReparaturAuftrag_ReparaturArt.ReparaturArtID AND dbo.tb_Personal.QualifikationID < dbo.tb_Reparaturart.MinQualifikation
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
               Top = 4
               Left = 51
               Bottom = 134
               Right = 242
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Personal"
            Begin Extent = 
               Top = 133
               Left = 272
               Bottom = 391
               Right = 452
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Qualifikation"
            Begin Extent = 
               Top = 241
               Left = 756
               Bottom = 371
               Right = 946
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_ZuordnungReparaturAuftrag_ReparaturArt"
            Begin Extent = 
               Top = 2
               Left = 467
               Bottom = 115
               Right = 658
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_Reparaturart"
            Begin Extent = 
               Top = 39
               Left = 806
               Bottom = 169
               Right = 984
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
         Filte' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'01_View_Auftraege_Personal_Qualifikation'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPane2', @value=N'r = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'01_View_Auftraege_Personal_Qualifikation'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_DiagramPaneCount', @value=2 , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'VIEW',@level1name=N'01_View_Auftraege_Personal_Qualifikation'
GO


