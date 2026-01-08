select M00admision.IDAdmisionOrigen, MONTH(M00admision.FechaEgreso) as mes, M00Institucion.razonsocial, count(*)
from m00admision inner join m00institucion on m00admision.idinstitucionfacturacion = m00institucion.idinstitucion
where year(M00admision.FechaEgreso)=2013 and MONTH(M00admision.FechaEgreso) in(10,11) and Estado='F'
group by M00admision.IDAdmisionOrigen, MONTH(M00admision.FechaEgreso) , M00Institucion.razonsocial
