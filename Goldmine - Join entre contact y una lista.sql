select distinct PHONE1 from (values('20044203732'),('23183670859'),
('30711672113'),
('30539097810'),
('30569618106')) v(cuit) inner join CONTACT1 on v.cuit=CONTACT1.PHONE1
