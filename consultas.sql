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



