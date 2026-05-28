delete from Ambulatorio where nroa = 1;
delete from Ambulatorio where nroa = 2;

delete from Medico where nroam = 1 and codm = 1;
delete from Medico where nroam = 2 and codm = 2;

delete from Paciente where codmp = 1 and codp = 1;
delete from Paciente where codmp = 2 and codp = 2;

delete from Consulta where codmc = 1 and codpc =1;
delete from Consulta where codmc = 2 and codpc =2;