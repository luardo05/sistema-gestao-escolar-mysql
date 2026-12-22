USE gerenciamento_escolar;
DELIMITER $$
CREATE TRIGGER nota_antes_insercao BEFORE INSERT ON notas FOR EACH ROW
BEGIN
 IF NEW.nota < 0 OR NEW.nota > 10 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='A nota deve estar entre 0 e 10';
 END IF;
END$$
CREATE TRIGGER nota_antes_atualizacao BEFORE UPDATE ON notas FOR EACH ROW
BEGIN
 IF NEW.nota < 0 OR NEW.nota > 10 THEN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='A nota deve estar entre 0 e 10';
 END IF;
END$$
CREATE TRIGGER nota_apos_atualizacao AFTER UPDATE ON notas FOR EACH ROW
BEGIN
 IF OLD.nota <> NEW.nota THEN
  INSERT INTO auditoria_notas(nota_id,nota_anterior,nota_nova)
  VALUES(NEW.nota_id,OLD.nota,NEW.nota);
 END IF;
END$$
CREATE TRIGGER pagamento_apos_atualizacao AFTER UPDATE ON pagamentos FOR EACH ROW
BEGIN
 IF OLD.situacao <> NEW.situacao THEN
  INSERT INTO auditoria_pagamentos(pagamento_id,situacao_anterior,situacao_nova)
  VALUES(NEW.pagamento_id,OLD.situacao,NEW.situacao);
 END IF;
END$$
CREATE TRIGGER pagamento_apos_insercao AFTER INSERT ON pagamentos FOR EACH ROW
BEGIN
 INSERT INTO auditoria_pagamentos(pagamento_id,situacao_anterior,situacao_nova)
 VALUES(NEW.pagamento_id,'criado',NEW.situacao);
END$$
DELIMITER ;
