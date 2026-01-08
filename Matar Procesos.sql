--genero query para matar los que bloquean
select 'kill ' + cast(spid as char(6)) from sysprocesses where blocked > 0


--genero query para matar los que bloquean LA CABEZA
select 'kill ' + cast(spid as char(6)) from sysprocesses 
where exists (select blocked from sysprocesses where blocked > 0) and  not exists (select spid from sysprocesses where blocked > 0)




-- mato todos los procesos de una base

select 'kill ' + cast(spid as char(6)) from sysprocesses where dbid in 
(SELECT dbid from sysdatabases where name like 'MEDIBASE3%')

kill 53    
kill 90 


kill 58    
kill 77    
kill 95 
kill 53    
kill 59    
kill 75    
kill 87    
kill 90    
kill 110   
kill 125   
kill 135   
kill 147   
kill 155   
kill 156   
kill 160   
kill 191
