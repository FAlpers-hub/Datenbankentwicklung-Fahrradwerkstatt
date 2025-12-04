USE [master]
GO
CREATE LOGIN [Azubi] WITH PASSWORD=N'Fahrrad', DEFAULT_DATABASE=[FahrradWerkstatt], CHECK_EXPIRATION=OFF, CHECK_POLICY=OFF
GO
use [master];
GO
USE [FahrradWerkstatt]
GO
CREATE USER [Azubi] FOR LOGIN [Azubi]
GO
