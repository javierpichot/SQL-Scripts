select * from contact1 where CONTACT like 'Jorge Luis Torrents%'

select * from contsupp where ACCOUNTNO='B2080843293#6#JAKJor'

select * from contsupp where title='B0042941937$ ISX8Sal'

select * from contact1 where COMPANY like'%San Bernardo%'

select * from contsupp where ACCOUNTNO='B2091046435#P@4X\Mar'

select * from CONTSUPP where RECTYPE='R' and  TITLE not in (select accountno from CONTACT1) order by CONTSUPREF,CONTACT


/*A:Hospital Materno Infantil Sa	B2060156845)L%X[;Hos	Lugar de Cirugia
A:Clinica Althea	B2010535062)_\LR=Cli	Lugar de Cirugia

A:Clinica Veronica	B1101135837%#{ K\cli	Lugar de Cirugia    B2070441559#!&A]KDr
A:Jujuy Clínica Mayo	A8070840453!3D*W Juj	Lugar de Cirugia
A:Salta Clínica Guemes	B0072044977%K8 R8Sal	Lugar de Cirugia
A:Salta Hospital Militar	B0083144280$3=MZ8Sal	Lugar de Cirugia        B2091045552#`32T\Hos
A:Salta Hospital San Bernardo	B0042941937$ ISX8Sal	Lugar de Cirugia    B2091046435#P@4X\Mar
A:Hospital Materno Gonzalez Ca	A8070840453!8@40 Hos	Lugar de Consulta   B2091046533)FGPV\Luc
*/
select * from contact1 where company like'%Hospital materno%'

update contsupp set title='B2091046435#P@4X\Mar' where title='B0042941937$ ISX8Sal'
update contsupp set title='B2091046533)FGPV\Luc' where title='A8070840453!8@40 Hos'
update contsupp set title='B2091045552#`32T\Hos' where title='B0083144280$3=MZ8Sal'
update contsupp set title='B2070441559#!&A]KDr' where title='B1101135837%#{ K\cli'



A:Clinica Veronica
A:Jujuy Clínica Mayo
A:Salta Clínica Guemes
A:Salta Hospital Militar
A:Salta Hospital San Bernardo
A:Hospital Materno Gonzalez Ca

select company from CONTACT1 where ACCOUNTNO in('B2070441559#!&A]KDr'
,'B2091045552#`32T\Hos'
,'B2091046435#P@4X\Mar'
,'B2091046533)FGPV\Luc')
