DELIMITER $$
CREATE PROCEDURE inserir_usuario(
nome VARCHAR(100),
email VARCHAR(100),
senha VARCHAR(100),
telefone VARCHAR(20)
)
BEGIN
INSERT INTO usuario(nome, email, senha, telefone)
VALUES(nome, email, senha, telefone);
END $$
DELIMITER ;

CALL inserir_usuario('Geise', 'geiseoi@gmail.com', 'senhaforte', '(48) 98632-3335');
CALL inserir_usuario('Mariana Silva', 'mariana.silva@gmail.com', 'Xk92#mPqL!', '(21) 96543-2187');
call inserir_usuario('Juliana Moreira', 'juliana.moreira@outlook.com', 'Pw0$dSgH#4', '(11) 97891-3342');

DELIMITER $$
CREATE PROCEDURE inserir_paciente(
usuario_id INT,
saldo DECIMAL(10,2)
)
BEGIN
INSERT INTO paciente(usuario_id, saldo)
VALUES (usuario_id, saldo);
END $$
DELIMITER ;

CALL inserir_paciente(16, 420.00);


DELIMITER $$
CREATE PROCEDURE inserir_profissional(
id INT,
profissional_id INT,
registro VARCHAR(100),
valor_consulta DECIMAL(10,2)
)
BEGIN
INSERT INTO profissional(id, profissional_id, registro, valor_consulta)
VALUES(id, profissional_id, registro, valor_consulta);
END $$
DELIMITER ;

call inserir_profissional(208, 17, 'CRM/SP 124456', 50.00);
call inserir_profissional(209, 18, 'CRM/BA 124456', 100.00);


DELIMITER $$
CREATE PROCEDURE inserir_consulta(
id INT,
paciente_id INT,
profissional_id INT
)
BEGIN
INSERT INTO consulta(id, paciente_id, profissional_id)
VALUES(id, paciente_id, profissional_id);
END $$
DELIMITER ;

call inserir_consulta (315, 102, 211);


