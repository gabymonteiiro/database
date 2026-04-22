INSERT INTO Usuario (nome, email, senha, telefone) VALUES 
('Fernanda Lima', 'fer.lima@gmail.com', 'f3rn4nd4_2026', '(11) 91234-5678'),
('Ricardo Ramos', 'ricardo.ramos@outlook.com', 'rr_secure_99', '(21) 98888-1122'),
('Juliana Paes', 'ju.paes@empresa.com.br', 'admin@123', '(31) 97777-3344'),
('Marcos Vinícius', 'marcos.v@techflow.io', 'mv_flow_2026', '(41) 96666-5566'),
('Beatriz Costa', 'bia.costa@academia.edu', 'bi@123456', '(51) 95555-7788'),
('Leo Rover', 'leo.rover@freelancer.com', 'tiago_dev_sql', '(61) 94444-9900'),
('Patrícia Amaral', 'paty.amaral@servicos.net', 'p@ty_pass', '(71) 93333-2211');
INSERT INTO Usuario (nome, email, senha, telefone) VALUES 
('Ricardo Cavalcante', 'ricardo.c@provedor.com.br', 'rc_2026_safe', '(11) 98822-3344'),
('Daniela Martins', 'daniela.martins.psi@gmail.com', 'dani_mart_77', '(21) 97733-4455'),
('Aline Rodrigues', 'aline.rodrigues@yahoo.com.br', 'aline_rod_123', '(41) 95555-6677'),
('Fernando Souza', 'fernando.souza88@uol.com.br', 'fer_souza_pwd', '(51) 94466-7788'),
('Camila Oliveira', 'camila.oliveira@icloud.com', 'camila_oli_2026', '(61) 93377-8899'),
('Patrícia Gomes', 'patricia.gomes@me.com', 'paty_gomes_safe', '(81) 91199-0011'),
('Bruno Moreira', 'bruno.moreira@bol.com.br', 'bruno_m_987', '(19) 99911-2233'),
('Larissa Machado', 'larissa.machado@proton.me', 'larissa_m_secure', '(48) 98822-3344');

INSERT INTO Paciente (usuario_id, saldo) VALUES 
(1, 150.50),
(2, 0.00),
(3, 1250.75),
(4, 55.00),
(5, 400.20),
(6, 120.90),
(7, 500.00);

INSERT INTO Profissional (id, profissional_id, registro, valor_consulta) VALUES 
(200, 8, 'CRM/SP 123456', 250.00),
(201, 9, 'CRP/RJ 98765-0', 100.50),
(202, 10, 'CRM/MG 443322', 300.00),
(203, 11, 'CRN/PR 112233', 150.00),
(204, 12, 'CRM/RS 556677', 140.00),
(205, 13, 'CRP/BA 009988', 200.00),
(206, 14, 'CRM/SC 776655', 210.00),
(207, 15, 'CRM/SP 716675', 60.00);


INSERT INTO Consulta (id, paciente_id, profissional_id, data_consulta) VALUES
(310, 102, 202, '2026-06-01 14:00:00'),
(311, 106, 206, '2026-06-02 10:00:00'),
(312, 104, 204, '2026-06-03 09:30:00'),
(313, 100, 207, '2026-06-04 16:00:00'),
(314, 105, 201, '2026-06-05 11:00:00');


INSERT INTO Pagamento (consulta_id, valor) VALUES 
(310, 300.00),
(311, 210.00),
(312, 140.00),
(313, 60.00),
(314, 100.50);

INSERT INTO Avaliacao (consulta_id, paciente_id, nota, comentario) VALUES 
(310, 102, 5, 'Excelente atendimento, o profissional foi muito atencioso.'),
(311, 106, 4, 'Muito bom, mas a consulta atrasou 10 minutos.'),
(312, 104, 5, 'Melhor nutricionista que já passei, dieta muito acessível.'),
(313, 100, 3, 'O atendimento foi ok, mas achei o valor um pouco alto para o tempo de consulta.'),
(314, 105, 5, 'Profissional fantástico, me ajudou muito com as crises de ansiedade.');
