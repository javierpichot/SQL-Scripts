/*Esto lista los contactos que tienen contrato y no estan en la lista*/
select * from CONTACT1 where KEY5 is not null and ltrim(rtrim(KEY5)) <> '' and LTRIM(rtrim(key1)) not in (select cuit from TEMPCUITS)

update CONTACT1 set EXT3='PASA' where KEY5 is not null and ltrim(rtrim(KEY5)) <> '' and LTRIM(rtrim(key1)) not in (select cuit from TEMPCUITS)

/* los que me paso carla*/
select * from CONTACT1 where KEY1 in (select cuit from TEMPCUITS)

update CONTACT1 set EXT3='PASA' where KEY1 in (select cuit from TEMPCUITS)

update CONTACT1 set EXT4='VAJA' where KEY5 is not null and ltrim(rtrim(KEY5)) <> '' and LTRIM(rtrim(key1)) not in (select cuit from TEMPCUITS)


select KEY1, COUNT(*) from CONTACT1 where EXT4='VAJA' group by KEY1 having COUNT(*) >1


/* punto 3  los datos de matias de la torre*/
select * from CONTACT1 where YEAR(lastdate) = 2013 and (KEY5 is null or ltrim(rtrim(KEY5)) = '' ) and LEFT(key4,6) = 'MATIAS'
update CONTACT1 set EXT3='PASA' where YEAR(lastdate) = 2013 and (KEY5 is null or ltrim(rtrim(KEY5)) = '' ) and LEFT(key4,6) = 'MATIAS'


/*ahora listo los que tengo que pasar*/
select * from CONTACT1 inner join CONTACT2 on contact1.accountno=contact2.ACCOUNTNO where EXT3='PASA'