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
