-- ver a tabela paciente com o nome
SELECT usuario.nome AS nome, paciente.id, paciente.usuario_id, paciente.saldo FROM paciente
JOIN usuario ON paciente.usuario_id = usuario.id;

-- ver a tabela do profissional com o nome
SELECT usuario.nome AS nome, profissional.id, profissional.profissional_id, profissional.registro, profissional.valor_consulta
FROM profissional JOIN usuario ON profissional.profissional_id = usuario.id;

-- ver por ordem crescente o valor da consulta dos 5 primeiros
SELECT usuario.nome AS 'nome do profissional', profissional.valor_consulta 
FROM profissional JOIN usuario ON profissional.profissional_id = usuario.id
ORDER BY valor_consulta ASC LIMIT 5;

-- ver consulta de um paciente especifico
SELECT 
usuario.nome AS paciente, consulta.data_consulta, paciente.id AS consulta_id
FROM consulta
JOIN paciente ON consulta.paciente_id = paciente.id
JOIN usuario ON paciente.usuario_id = usuario.id
WHERE usuario.nome = 'Fernanda Lima';

-- quantas consultas cada cliente ja fez
SELECT u.nome AS paciente, COUNT(c.id) AS total_consultas
FROM consulta c
JOIN paciente pa ON c.paciente_id = pa.id
JOIN usuario u ON pa.usuario_id = u.id
GROUP BY u.nome
ORDER BY total_consultas DESC;


-- clientes que nunca fizeram consulta
SELECT u.nome AS paciente
FROM paciente pa
JOIN usuario u ON pa.usuario_id = u.id
LEFT JOIN consulta c ON c.paciente_id = pa.id
WHERE c.id IS NULL

