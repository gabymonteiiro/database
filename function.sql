use nutrimente;

-- ver o valor da consulta de um profissional por id
DELIMITER $$
CREATE FUNCTION fn_valor_consulta(p_prof_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE valor DECIMAL(10,2);

    SELECT valor_consulta INTO valor
    FROM profissional
    WHERE id = p_prof_id;

    RETURN valor;
END $$
DELIMITER ;

select fn_valor_consulta(204);