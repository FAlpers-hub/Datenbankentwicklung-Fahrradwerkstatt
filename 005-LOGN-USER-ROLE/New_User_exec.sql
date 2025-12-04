USE [FahrradWerkstatt]
GO
CREATE USER [Azubi1] FOR LOGIN [Azubi]
GO
use [FahrradWerkstatt]
GO
GRANT EXECUTE ON [dbo].[sp_ZumutbareArbeitsbelastung] TO [Azubi1]
GO
