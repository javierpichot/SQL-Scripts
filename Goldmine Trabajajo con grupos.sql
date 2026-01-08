select * from contgrps where accountno like '*M%'


select Accountno from contgrps where USERID=(select recid from CONTGRPS where ref='EXPPAO')


