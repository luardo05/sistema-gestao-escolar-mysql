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
