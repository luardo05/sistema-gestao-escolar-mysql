USE gerenciamento_escolar;
-- Execute em uma sessão dedicada. O exemplo desfaz as alterações.
START TRANSACTION;
INSERT INTO matriculas(aluno_id,turma_id,ano_letivo,data_matricula)
VALUES(1,1,2030,'2030-02-01');
SET @nova_matricula=LAST_INSERT_ID();
SAVEPOINT matricula_criada;
INSERT INTO pagamentos(matricula_id,mes_referencia,valor)
VALUES(@nova_matricula,'2030-03-01',450);
ROLLBACK TO SAVEPOINT matricula_criada;
ROLLBACK;
-- Use COMMIT após verificar as alterações em um fluxo real.
