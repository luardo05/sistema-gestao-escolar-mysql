USE gerenciamento_escolar;
SELECT * FROM alunos ORDER BY nome_completo LIMIT 10;
SELECT DISTINCT ano_letivo FROM matriculas;
SELECT * FROM alunos WHERE data_nascimento BETWEEN '2008-01-01' AND '2010-12-31';
SELECT * FROM pagamentos WHERE situacao IN ('pendente','atrasado');
SELECT * FROM alunos WHERE nome_completo LIKE 'Ana%';
SELECT * FROM pagamentos WHERE data_pagamento IS NULL;
-- O exemplo de ALTER usa uma tabela temporária.
CREATE TEMPORARY TABLE exemplo_aula (id INT PRIMARY KEY, texto_valor VARCHAR(30));
ALTER TABLE exemplo_aula ADD COLUMN ativo BOOLEAN DEFAULT TRUE;
INSERT INTO exemplo_aula(id,texto_valor) VALUES(1,'Exemplo');
UPDATE exemplo_aula SET texto_valor='Atualizado' WHERE id=1;
DELETE FROM exemplo_aula WHERE id=1;
DROP TEMPORARY TABLE exemplo_aula;
