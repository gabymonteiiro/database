use nutrimente;

-- ver tabela de consulta com nome do paciente e profissional
CREATE VIEW vw_consultas AS
SELECT up.nome AS Paciente, uf.nome AS Profissional,
c.data_consulta AS 'Data'
FROM consulta c JOIN paciente p
ON c.paciente_id = p.id
JOIN usuario up
ON p.usuario_id = up.id
JOIN profissional pr
ON c.profissional_id = pr.id
JOIN usuario uf 
ON pr.profissional_id = uf.id;


SELECT * FROM vw_consultas;

-- ver a media de avaliaçoes dos profissionais
CREATE VIEW vw_media_avaliacoes AS
SELECT 
    uf.nome AS profissional,
    AVG(av.nota) AS media_avaliacao,
    COUNT(av.id) AS total_avaliacoes
FROM avaliacao av
JOIN consulta c ON av.consulta_id = c.id
JOIN profissional pr ON c.profissional_id = pr.id
JOIN usuario uf ON pr.profissional_id = uf.id
GROUP BY uf.nome;

SELECT * FROM vw_media_avaliacoes;

 