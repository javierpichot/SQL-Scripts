 
use master 
go 
sp_configure 'show advanced options',1 
go 
reconfigure with override 
go 
sp_configure 'Database Mail XPs',1 
--go 
--sp_configure 'SQL Mail XPs',0 
go 
reconfigure 
go 
 
-------------------------------------------------------------------------------------------------- 
-- BEGIN Mail Settings dba 
-------------------------------------------------------------------------------------------------- 
IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'dba')  
  BEGIN 
    --CREATE Profile [dba] 
    EXECUTE msdb.dbo.sysmail_add_profile_sp 
      @profile_name = 'dba', 
      @description  = 'mail para dba'; 
  END --IF EXISTS profile 
   
  IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'dba') 
  BEGIN 
    --CREATE Account [dba] 
    EXECUTE msdb.dbo.sysmail_add_account_sp 
    @account_name            = 'dba', 
    @email_address           = 'javier.pichot@sanatoriomaterdei.com.ar', 
    @display_name            = 'DBA - Javier Pichot', 
    @replyto_address         = 'javier.pichot@sanatoriomaterdei.com.ar', 
    @description             = 'dba', 
    @mailserver_name         = '192.168.1.90', 
    @mailserver_type         = 'SMTP', 
    @port                    = '25', 
    @username                =  NULL , 
    @password                =  NULL ,  
    @use_default_credentials =  0 , 
    @enable_ssl              =  0 ; 
  END --IF EXISTS  account 
   
IF NOT EXISTS(SELECT * 
              FROM msdb.dbo.sysmail_profileaccount pa 
                INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
                INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
              WHERE p.name = 'dba' 
                AND a.name = 'dba')  
  BEGIN 
    -- Associate Account [dba] to Profile [dba] 
    EXECUTE msdb.dbo.sysmail_add_profileaccount_sp 
      @profile_name = 'dba', 
      @account_name = 'dba', 
      @sequence_number = 1 ; 
  END  
--IF EXISTS associate accounts to profiles 
--------------------------------------------------------------------------------------------------- 
-- Drop Settings For dba 
-------------------------------------------------------------------------------------------------- 
/* 
IF EXISTS(SELECT * 
            FROM msdb.dbo.sysmail_profileaccount pa 
              INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
              INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
            WHERE p.name = 'dba' 
              AND a.name = 'dba') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profileaccount_sp @profile_name = 'dba',@account_name = 'dba' 
  END  
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'dba') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_account_sp @account_name = 'dba' 
  END 
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'dba')  
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profile_sp @profile_name = 'dba' 
  END 
*/ 
   
-------------------------------------------------------------------------------------------------- 
-- BEGIN Mail Settings MBService 
-------------------------------------------------------------------------------------------------- 
IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'MBService')  
  BEGIN 
    --CREATE Profile [MBService] 
    EXECUTE msdb.dbo.sysmail_add_profile_sp 
      @profile_name = 'MBService', 
      @description  = 'MediBase Service Account'; 
  END --IF EXISTS profile 
   
  IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'MBServices') 
  BEGIN 
    --CREATE Account [MBServices] 
    EXECUTE msdb.dbo.sysmail_add_account_sp 
    @account_name            = 'MBServices', 
    @email_address           = 'mb3services@smdei.com', 
    @display_name            = 'Sanatorio Mater Dei', 
    @replyto_address         = 'mb3services@smdei.com', 
    @description             = 'Medibase Services', 
    @mailserver_name         = '192.168.1.90', 
    @mailserver_type         = 'SMTP', 
    @port                    = '25', 
    @username                =  NULL , 
    @password                =  NULL ,  
    @use_default_credentials =  1 , 
    @enable_ssl              =  0 ; 
  END --IF EXISTS  account 
   
IF NOT EXISTS(SELECT * 
              FROM msdb.dbo.sysmail_profileaccount pa 
                INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
                INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
              WHERE p.name = 'MBService' 
                AND a.name = 'MBServices')  
  BEGIN 
    -- Associate Account [MBServices] to Profile [MBService] 
    EXECUTE msdb.dbo.sysmail_add_profileaccount_sp 
      @profile_name = 'MBService', 
      @account_name = 'MBServices', 
      @sequence_number = 1 ; 
  END  
--IF EXISTS associate accounts to profiles 
--------------------------------------------------------------------------------------------------- 
-- Drop Settings For MBService 
-------------------------------------------------------------------------------------------------- 
/* 
IF EXISTS(SELECT * 
            FROM msdb.dbo.sysmail_profileaccount pa 
              INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
              INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
            WHERE p.name = 'MBService' 
              AND a.name = 'MBServices') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profileaccount_sp @profile_name = 'MBService',@account_name = 'MBServices' 
  END  
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'MBServices') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_account_sp @account_name = 'MBServices' 
  END 
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'MBService')  
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profile_sp @profile_name = 'MBService' 
  END 
*/ 
   
-------------------------------------------------------------------------------------------------- 
-- BEGIN Mail Settings MesaDeAyuda 
-------------------------------------------------------------------------------------------------- 
IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'MesaDeAyuda')  
  BEGIN 
    --CREATE Profile [MesaDeAyuda] 
    EXECUTE msdb.dbo.sysmail_add_profile_sp 
      @profile_name = 'MesaDeAyuda', 
      @description  = ''; 
  END --IF EXISTS profile 
   
  IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'MesaDeAyuda') 
  BEGIN 
    --CREATE Account [MesaDeAyuda] 
    EXECUTE msdb.dbo.sysmail_add_account_sp 
    @account_name            = 'MesaDeAyuda', 
    @email_address           = 'mesadeayudasistemas@smdei.com', 
    @display_name            = 'Mesadeayuda', 
    @replyto_address         = 'mesadeayudasistemas@smdei.com', 
    @description             = '', 
    @mailserver_name         = '192.168.1.90', 
    @mailserver_type         = 'SMTP', 
    @port                    = '25', 
    @username                =  NULL , 
    @password                =  NULL ,  
    @use_default_credentials =  0 , 
    @enable_ssl              =  0 ; 
  END --IF EXISTS  account 
   
IF NOT EXISTS(SELECT * 
              FROM msdb.dbo.sysmail_profileaccount pa 
                INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
                INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
              WHERE p.name = 'MesaDeAyuda' 
                AND a.name = 'MesaDeAyuda')  
  BEGIN 
    -- Associate Account [MesaDeAyuda] to Profile [MesaDeAyuda] 
    EXECUTE msdb.dbo.sysmail_add_profileaccount_sp 
      @profile_name = 'MesaDeAyuda', 
      @account_name = 'MesaDeAyuda', 
      @sequence_number = 1 ; 
  END  
--IF EXISTS associate accounts to profiles 
--------------------------------------------------------------------------------------------------- 
-- Drop Settings For MesaDeAyuda 
-------------------------------------------------------------------------------------------------- 
/* 
IF EXISTS(SELECT * 
            FROM msdb.dbo.sysmail_profileaccount pa 
              INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
              INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
            WHERE p.name = 'MesaDeAyuda' 
              AND a.name = 'MesaDeAyuda') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profileaccount_sp @profile_name = 'MesaDeAyuda',@account_name = 'MesaDeAyuda' 
  END  
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'MesaDeAyuda') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_account_sp @account_name = 'MesaDeAyuda' 
  END 
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'MesaDeAyuda')  
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profile_sp @profile_name = 'MesaDeAyuda' 
  END 
*/ 
   
-------------------------------------------------------------------------------------------------- 
-- BEGIN Mail Settings Javier Pichot 
-------------------------------------------------------------------------------------------------- 
IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'Javier Pichot')  
  BEGIN 
    --CREATE Profile [Javier Pichot] 
    EXECUTE msdb.dbo.sysmail_add_profile_sp 
      @profile_name = 'Javier Pichot', 
      @description  = ''; 
  END --IF EXISTS profile 
   
  IF NOT EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'Javier') 
  BEGIN 
    --CREATE Account [Javier] 
    EXECUTE msdb.dbo.sysmail_add_account_sp 
    @account_name            = 'Javier', 
    @email_address           = 'javier@vladimir.com.ar', 
    @display_name            = 'Javier Pichot', 
    @replyto_address         = 'javier@vladimir.com.ar', 
    @description             = 'Javier', 
    @mailserver_name         = 'smtp.gmail.com', 
    @mailserver_type         = 'SMTP', 
    @port                    = '465', 
    @username                = 'javier@vladimir.com.ar', 
    @password                = 'NotTheRealPassword',  
    @use_default_credentials =  0 , 
    @enable_ssl              =  0 ; 
  END --IF EXISTS  account 
   
IF NOT EXISTS(SELECT * 
              FROM msdb.dbo.sysmail_profileaccount pa 
                INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
                INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
              WHERE p.name = 'Javier Pichot' 
                AND a.name = 'Javier')  
  BEGIN 
    -- Associate Account [Javier] to Profile [Javier Pichot] 
    EXECUTE msdb.dbo.sysmail_add_profileaccount_sp 
      @profile_name = 'Javier Pichot', 
      @account_name = 'Javier', 
      @sequence_number = 1 ; 
  END  
--IF EXISTS associate accounts to profiles 
--------------------------------------------------------------------------------------------------- 
-- Drop Settings For Javier Pichot 
-------------------------------------------------------------------------------------------------- 
/* 
IF EXISTS(SELECT * 
            FROM msdb.dbo.sysmail_profileaccount pa 
              INNER JOIN msdb.dbo.sysmail_profile p ON pa.profile_id = p.profile_id 
              INNER JOIN msdb.dbo.sysmail_account a ON pa.account_id = a.account_id   
            WHERE p.name = 'Javier Pichot' 
              AND a.name = 'Javier') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profileaccount_sp @profile_name = 'Javier Pichot',@account_name = 'Javier' 
  END  
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_account WHERE  name = 'Javier') 
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_account_sp @account_name = 'Javier' 
  END 
IF EXISTS(SELECT * FROM msdb.dbo.sysmail_profile WHERE  name = 'Javier Pichot')  
  BEGIN 
    EXECUTE msdb.dbo.sysmail_delete_profile_sp @profile_name = 'Javier Pichot' 
  END 
*/ 