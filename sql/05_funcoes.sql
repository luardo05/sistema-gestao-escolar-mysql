USE gerenciamento_escolar;
DELIMITER $$
CREATE FUNCTION situacao_academica(p_media DECIMAL(5,2))
RETURNS VARCHAR(20) DETERMINISTIC NO SQL
BEGIN
 RETURN CASE WHEN p_media IS NULL THEN 'Sem notas'
             WHEN p_media >= 6 THEN 'Aprovado' ELSE 'Revisão' END;
END$$
DELIMITER ;
