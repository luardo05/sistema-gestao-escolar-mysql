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

USE gerenciamento_escolar;
SELECT c.nome, COUNT(DISTINCT e.aluno_id) AS alunos
FROM cursos c LEFT JOIN turmas cl ON cl.curso_id=c.curso_id
LEFT JOIN matriculas e ON e.turma_id=cl.turma_id GROUP BY c.curso_id,c.nome;
SELECT turma_id, AVG(nota) AS media_notas, MIN(nota) AS menor, MAX(nota) AS maior
FROM notas GROUP BY turma_id HAVING AVG(nota)<6;
SELECT e.aluno_id, SUM(p.valor) AS total_pago FROM matriculas e
JOIN pagamentos p ON p.matricula_id=e.matricula_id AND p.situacao='pago'
GROUP BY e.aluno_id;
SELECT s.aluno_id,s.nome_completo FROM alunos s LEFT JOIN matriculas e
ON e.aluno_id=s.aluno_id WHERE e.matricula_id IS NULL;
SELECT s.nome, cs.turma_id FROM turma_disciplinas cs RIGHT JOIN disciplinas s
ON s.disciplina_id=cs.disciplina_id;
SELECT aluno_id,media_notas FROM medias_alunos
WHERE media_notas < (SELECT AVG(media_notas) FROM medias_alunos);
SELECT nota, CASE WHEN nota>=6 THEN 'Aprovado' ELSE 'Revisão' END AS situacao FROM notas LIMIT 20;

USE gerenciamento_escolar;
SELECT aluno_id, ano_letivo, media_notas, situacao_academica(media_notas)
FROM medias_alunos ORDER BY media_notas DESC LIMIT 20;
WITH classificados AS (
 SELECT c.curso_id,e.aluno_id,AVG(g.nota) AS media_notas,
 DENSE_RANK() OVER(PARTITION BY c.curso_id ORDER BY AVG(g.nota) DESC) AS posicao
 FROM notas g JOIN matriculas e ON e.matricula_id=g.matricula_id
 JOIN turmas c ON c.turma_id=e.turma_id
 GROUP BY c.curso_id,e.aluno_id
)
SELECT * FROM classificados WHERE posicao<=5 ORDER BY curso_id,posicao,aluno_id;
SELECT * FROM pagamentos_atrasados;

USE gerenciamento_escolar;

-- 1. Secretaria: Alunos por curso | JOIN e COUNT DISTINCT
SELECT c.nome, COUNT(DISTINCT e.aluno_id) AS total FROM cursos c LEFT JOIN turmas cl ON cl.curso_id=c.curso_id LEFT JOIN matriculas e ON e.turma_id=cl.turma_id GROUP BY c.curso_id,c.nome;

-- 2. Secretaria: Alunos sem matrícula | LEFT JOIN e IS NULL
SELECT s.aluno_id,s.nome_completo FROM alunos s LEFT JOIN matriculas e ON e.aluno_id=s.aluno_id WHERE e.matricula_id IS NULL;

-- 3. Secretaria: Matrículas por ano | GROUP BY
SELECT ano_letivo,COUNT(*) AS total FROM matriculas GROUP BY ano_letivo;

-- 4. Secretaria: Turmas por curso | LEFT JOIN
SELECT c.nome,cl.codigo FROM cursos c LEFT JOIN turmas cl ON cl.curso_id=c.curso_id ORDER BY c.nome,cl.codigo;

-- 5. Coordenação: Média por turma | AVG
SELECT cl.codigo,AVG(g.nota) AS media_notas FROM turmas cl JOIN notas g ON g.turma_id=cl.turma_id GROUP BY cl.turma_id,cl.codigo;

-- 6. Coordenação: Alunos abaixo de seis | HAVING
SELECT s.aluno_id,s.nome_completo,AVG(g.nota) AS media_notas FROM alunos s JOIN matriculas e ON e.aluno_id=s.aluno_id JOIN notas g ON g.matricula_id=e.matricula_id GROUP BY s.aluno_id,s.nome_completo HAVING AVG(g.nota)<6;

-- 7. Coordenação: Disciplinas com maior reprovação | CASE e SUM
SELECT s.nome,AVG(CASE WHEN g.nota<6 THEN 1 ELSE 0 END) AS taxa_revisao FROM disciplinas s JOIN turma_disciplinas cs ON cs.disciplina_id=s.disciplina_id JOIN notas g ON g.turma_disciplina_id=cs.turma_disciplina_id GROUP BY s.disciplina_id,s.nome ORDER BY taxa_revisao DESC;

-- 8. Coordenação: Frequência por aluno | AVG e JOIN
SELECT e.aluno_id,AVG(a.presente) AS taxa_frequencia FROM matriculas e JOIN frequencias a ON a.matricula_id=e.matricula_id GROUP BY e.aluno_id;

-- 9. Financeiro: Pagamentos atrasados | VIEW
SELECT * FROM pagamentos_atrasados;

-- 10. Financeiro: Receita recebida por ano | SUM
SELECT e.ano_letivo,SUM(p.valor) AS receita FROM pagamentos p JOIN matriculas e ON e.matricula_id=p.matricula_id WHERE p.situacao='pago' GROUP BY e.ano_letivo;

-- 11. Financeiro: Valores por situação | GROUP BY
SELECT situacao,SUM(valor) AS total FROM pagamentos GROUP BY situacao;

-- 12. RH: Disciplinas por professor | COUNT DISTINCT
SELECT t.professor_id,t.nome_completo,COUNT(DISTINCT cs.disciplina_id) AS disciplinas FROM professores t LEFT JOIN turma_disciplinas cs ON cs.professor_id=t.professor_id GROUP BY t.professor_id,t.nome_completo ORDER BY disciplinas DESC;

-- 13. RH: Distribuição de turmas | COUNT
SELECT t.professor_id,t.nome_completo,COUNT(DISTINCT cs.turma_id) AS turmas FROM professores t LEFT JOIN turma_disciplinas cs ON cs.professor_id=t.professor_id GROUP BY t.professor_id,t.nome_completo;

-- 14. Diretoria: Desempenho por curso | Múltiplos JOINs
SELECT c.nome,AVG(g.nota) AS media_notas FROM cursos c JOIN turmas cl ON cl.curso_id=c.curso_id JOIN notas g ON g.turma_id=cl.turma_id GROUP BY c.curso_id,c.nome;

-- 15. Diretoria: Cinco melhores por curso | DENSE_RANK
WITH classificacao AS (SELECT cl.curso_id,e.aluno_id,AVG(g.nota) AS media_notas,DENSE_RANK() OVER(PARTITION BY cl.curso_id ORDER BY AVG(g.nota) DESC) AS pos FROM turmas cl JOIN matriculas e ON e.turma_id=cl.turma_id JOIN notas g ON g.matricula_id=e.matricula_id GROUP BY cl.curso_id,e.aluno_id) SELECT * FROM classificacao WHERE pos<=5 ORDER BY curso_id,pos;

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

USE gerenciamento_escolar;
-- Compare os planos antes e depois de adicionar um índice em uma base limpa.
EXPLAIN SELECT * FROM pagamentos WHERE situacao='atrasado' AND mes_referencia='2025-03-01';
CREATE INDEX idx_pagamentos_situacao_mes ON pagamentos(situacao,mes_referencia);
EXPLAIN SELECT * FROM pagamentos WHERE situacao='atrasado' AND mes_referencia='2025-03-01';
