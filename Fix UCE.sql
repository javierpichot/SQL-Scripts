select * from m00comodidadutilizada where numeroadmision='04693671'

select * from m00atencionrealizada where numeroadmision='04693671' and idatenciontipo=2

update m00comodidadutilizada set idatencionrealizada= 360445 where idcomodidadutilizada=488630

update m00atencionrealizada set idcomodidadutilizada=488630 where idatencionrealizada= 360445 