select * from CONTSUPP where RECTYPE ='R' and CONTSUPREF='Medico de'

and ACCOUNTNO='A9073044033%L/6YFHos'


select ACCOUNTNO,CONTACT from CONTACT1 where KEY1='medico' and ACCOUNTNO in (select ACCOUNTNO from CONTSUPP)


select ACCOUNTNO,COMPANY from CONTACT1 where KEY1='institucion' and ACCOUNTNO in (select ACCOUNTNO from CONTSUPP)

select Med.ACCOUNTNO as ACCMedico, med.CONTACT as Medico, Inst.accountno as ACCInst, inst.company as institucion
from CONTACT1 Med
inner join CONTSUPP on Med.ACCOUNTNO=CONTSUPP.ACCOUNTNO
inner join CONTACT1 Inst on Inst.ACCOUNTNO=CONTSUPP.TITLE and CONTSUPP.CONTSUPREF='Medico de'
where med.CONTACT is not null and Inst.COMPANY is not null
order by institucion,Medico


select distinct contact2.UMEDICOREC, inst.company
from CONTACT2 inner join contact1 paciente on paciente.ACCOUNTNO = CONTACT2.ACCOUNTNO
inner join CONTSUPP on paciente.ACCOUNTNO=CONTSUPP.ACCOUNTNO
inner join CONTACT1 Inst on Inst.ACCOUNTNO=CONTSUPP.TITLE and CONTSUPP.CONTSUPREF='Lugar de consulta'

where UMEDICOREC is not null
order by COMPANY


sp_spaceused


