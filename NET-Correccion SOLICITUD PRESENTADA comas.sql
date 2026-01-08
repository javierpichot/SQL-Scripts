--DEAR ZIP COUNTRY
select zip,SUBSTRING(zip,1,len(zip)-3) +','+ right(zip,2) from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(zip,3),1)='.'

select zip,SUBSTRING(zip,1,len(zip)-2) +','+ right(zip,1) + '0' from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(zip,2),1)='.'


select zip,REPLACE(zip,'.','') from contsupp 
where contact='SOLICITUD PRESENTADA'

select COUNTRY,SUBSTRING(COUNTRY,1,len(COUNTRY)-3) +','+ right(COUNTRY,2) from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(COUNTRY,3),1)='.'

select COUNTRY,SUBSTRING(COUNTRY,1,len(COUNTRY)-2) +','+ right(COUNTRY,1)+'0' from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(COUNTRY,2),1)='.'


select COUNTRY,REPLACE(COUNTRY,'.','') from contsupp 
where contact='SOLICITUD PRESENTADA'

select DEAR,SUBSTRING(DEAR,1,len(DEAR)-3) +','+ right(DEAR,2) from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(DEAR,3),1)='.'




update contsupp set zip= SUBSTRING(zip,1,len(zip)-3) +','+ right(zip,2)
where contact='SOLICITUD PRESENTADA'
and left(right(zip,3),1)='.'

update contsupp set zip= SUBSTRING(zip,1,len(zip)-2) +','+ right(zip,1) + '0' from contsupp 
where contact='SOLICITUD PRESENTADA'
and left(right(zip,2),1)='.'

--update contsupp set zip= REPLACE(zip,'.','') 
--where contact='SOLICITUD PRESENTADA'

update contsupp set COUNTRY = SUBSTRING(COUNTRY,1,len(COUNTRY)-3) +','+ right(COUNTRY,2) 
where contact='SOLICITUD PRESENTADA'
and left(right(COUNTRY,3),1)='.'

update contsupp set COUNTRY = SUBSTRING(COUNTRY,1,len(COUNTRY)-2) +','+ right(COUNTRY,1)+'0' 
where contact='SOLICITUD PRESENTADA'
and left(right(COUNTRY,2),1)='.'

--update contsupp set COUNTRY = REPLACE(COUNTRY,'.','') 
--where contact='SOLICITUD PRESENTADA'

update contsupp set DEAR=SUBSTRING(DEAR,1,len(DEAR)-3) +','+ right(DEAR,2) 
where contact='SOLICITUD PRESENTADA'
and left(right(DEAR,3),1)='.'

update contsupp set DEAR=REPLACE(DEAR,'.',',') from contsupp 
where contact='SOLICITUD PRESENTADA'

