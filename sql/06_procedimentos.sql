USE gerenciamento_escolar;
DELIMITER $$
CREATE PROCEDURE historico_aluno(IN p_aluno INT UNSIGNED)
BEGIN
 SELECT e.ano_letivo, c.codigo, s.nome AS nome_disciplina, g.avaliacao, g.nota
 FROM matriculas e JOIN turmas c ON c.turma_id=e.turma_id
 JOIN notas g ON g.matricula_id=e.matricula_id
 JOIN turma_disciplinas cs ON cs.turma_disciplina_id=g.turma_disciplina_id
 JOIN disciplinas s ON s.disciplina_id=cs.disciplina_id
 WHERE e.aluno_id=p_aluno ORDER BY e.ano_letivo, s.nome;
END$$
CREATE PROCEDURE media_aluno(IN p_aluno INT UNSIGNED, OUT p_media DECIMAL(5,2))
BEGIN
 SELECT AVG(g.nota) INTO p_media FROM notas g
 JOIN matriculas e ON e.matricula_id=g.matricula_id WHERE e.aluno_id=p_aluno;
END$$
CREATE PROCEDURE alunos_inadimplentes()
BEGIN
 SELECT DISTINCT s.aluno_id, s.nome_completo FROM alunos s
 JOIN matriculas e ON e.aluno_id=s.aluno_id
 JOIN pagamentos p ON p.matricula_id=e.matricula_id WHERE p.situacao='atrasado';
END$$
CREATE PROCEDURE registrar_matricula(IN p_aluno INT UNSIGNED, IN p_turma INT UNSIGNED,
 IN p_ano SMALLINT UNSIGNED, OUT p_id INT UNSIGNED)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
 BEGIN
  ROLLBACK;
  RESIGNAL;
 END;
 START TRANSACTION;
 INSERT INTO matriculas(aluno_id,turma_id,ano_letivo,data_matricula)
 VALUES(p_aluno,p_turma,p_ano,CURRENT_DATE);
 SET p_id=LAST_INSERT_ID();
 COMMIT;
END$$
CREATE PROCEDURE desempenho_turma(IN p_turma INT UNSIGNED)
BEGIN
 SELECT COUNT(DISTINCT e.aluno_id) AS alunos, AVG(g.nota) AS media_notas
 FROM matriculas e LEFT JOIN notas g ON g.matricula_id=e.matricula_id
 WHERE e.turma_id=p_turma;
END$$
CREATE PROCEDURE exemplo_acumulacao(IN p_limite INT, INOUT p_total INT)
BEGIN
 DECLARE n INT DEFAULT 1;
 IF p_limite < 0 THEN
  SET p_total=0;
 ELSE
  WHILE n <= p_limite DO
   SET p_total=p_total+n;
   SET n=n+1;
  END WHILE;
 END IF;
END$$
DELIMITER ;
