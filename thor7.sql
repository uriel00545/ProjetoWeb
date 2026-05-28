
SELECT codm,COUNT(n_consultas) FROM medico
GROUP BY codm
HAVING(n_consultas) > 1
ORDER BY codm;

update Pessoa set nome = 'Marcos paulo' where especialidade = 'Ortopedista';
