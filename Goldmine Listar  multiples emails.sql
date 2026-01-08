SELECT  c1.accountno,
c1.CONTACt,
ws.actvcode NumeroProfesor,
ws.ref as Ref,
ws.resultcode as Resulado,
c1.company as Colegio,
c1.key3 as Ciclo,
c1.mergecodes as Interes,
c1.key5 as IDSIGEDU,
ws.createby as Usuario,
ws.lastdate as FechaReunion,
ws.notes as notas,
e.email1, e.email2, e.email3
 

--select c1.accountno, company, CONTACT, e.email1, e.email2, e.email3
  from CONTACT1 c1 left outer join
    (
      select accountno,
        MAX(case when rowno = 1 then email end) as email1,
        MAX(case when rowno = 2 then email end) as email2,
        MAX(case when rowno = 3 then email end) as email3
	from
	  (select accountno,
                  row_number() over(partition by accountno order by contsupref) as rowno,
		  case
		    when ADDRESS1 is null then CONTSUPREF
		    when ADDRESS1 is not null  then contsupref + address1
		  end as email
	     from CONTSUPP where CONTACT = 'E-mail Address'
	  ) as e2
	group by accountno
    ) as e
    on c1.ACCOUNTNO = e.ACCOUNTNO
    inner join conthist as ws on C1.ACCOUNTNO = ws.ACCOUNTNO and ws.ref like '%director%'
 
WHERE
ws.srectype = 'A'
and c1.key1 = 'Cliente'
    