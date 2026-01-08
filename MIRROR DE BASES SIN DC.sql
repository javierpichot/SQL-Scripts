/* CREO EL CERTIFICADO del Primer Server*/
USE master

CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'password';

GO


CREATE CERTIFICATE Server1_cert WITH SUBJECT = 'Server1 certificate for database mirroring'

GO


CREATE ENDPOINT Endpoint_Mirroring STATE = STARTED

AS TCP(LISTENER_PORT = 5022, LISTENER_IP = ALL)

FOR DATABASE_MIRRORING (AUTHENTICATION = CERTIFICATE Server1_cert,

ENCRYPTION = REQUIRED ALGORITHM AES, ROLE = ALL);

GO

BACKUP CERTIFICATE Server1_cert TO FILE = 'd:\aa\Server1_cert.cer';

GO

/* CREO EL CERTIFICADO del Segundo Server*/
USE master

CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'password';

GO

CREATE CERTIFICATE Server2_cert WITH SUBJECT = 'Server2 certificate for database mirroring'

GO

CREATE ENDPOINT Endpoint_Mirroring STATE = STARTED

AS TCP(LISTENER_PORT = 5022, LISTENER_IP = ALL)

FOR DATABASE_MIRRORING (AUTHENTICATION = CERTIFICATE Server2_cert,

ENCRYPTION = REQUIRED ALGORITHM AES, ROLE = ALL);

GO

BACKUP CERTIFICATE Server2_cert TO FILE = 'd:\aa\Server2_cert.cer';

GO
/* +++++++++++++++++++++++++++++++++++++++++++*/
/* COPIO LOS CERTIFICADOS DE UN SERVER A OTRO*/
/* +++++++++++++++++++++++++++++++++++++++++++*/

/* CREO EL ENDPOINT EN EL Segundo server*/
USE master

CREATE LOGIN login_mirroring WITH PASSWORD = 'Password';

GO


CREATE USER login_mirroring

FOR LOGIN login_mirroring

GO


CREATE CERTIFICATE Server2_cert

AUTHORIZATION login_mirroring

FROM FILE = 'd:\aa\Server2_cert.cer'

GO



GRANT CONNECT ON ENDPOINT::Endpoint_Mirroring TO [login_mirroring];

GO

/* CREO EL ENDPOINT EN EL Segundo server*/
USE master;

CREATE LOGIN login_mirroring WITH PASSWORD = 'password';

GO

CREATE USER login_mirroring

FOR LOGIN login_mirroring

GO

CREATE CERTIFICATE Server1_cert

AUTHORIZATION login_mirroring

FROM FILE = 'd:\aa\Server1_cert.cer'

GO


GRANT CONNECT ON ENDPOINT::Endpoint_Mirroring TO [login_mirroring];

GO

/* +++++++++++++++++++++++++++++++++++++++++++*/
/* Mirroreo las bases+++++++++++++++++++++++++*/
/* Primero hago full backup y restore la dejo */
/* en NORECOVERY, si es necesario aplico los TRN*/
/* +++++++++++++++++++++++++++++++++++++++++++*/

--en server espejo
ALTER DATABASE pichot SET PARTNER = 'TCP://SERVER1:5022';
--en server principal
ALTER DATABASE pichot SET PARTNER = 'TCP://SERVER1:5022';

/* +++++++++++++++++++++++++++++++++++++++++++*/
/* PARA ROMPER UN MIRROR*/
/* +++++++++++++++++++++++++++++++++++++++++++*/

--Solo rompo el mirror
ALTER DATABASE pichot SET PARTNER OFF

--Esto es para dejar el mirror operativo
ALTER DATABASE pichot SET PARTNER OFF
RESTORE DATABASE pichot WITH RECOVERY;

