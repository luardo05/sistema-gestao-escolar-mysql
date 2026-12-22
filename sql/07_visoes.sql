USE gerenciamento_escolar;
CREATE OR REPLACE VIEW medias_alunos AS
SELECT e.aluno_id, e.ano_letivo, AVG(g.nota) AS media_notas
FROM matriculas e JOIN notas g ON g.matricula_id=e.matricula_id
GROUP BY e.aluno_id, e.ano_letivo;
CREATE OR REPLACE VIEW pagamentos_atrasados AS
SELECT p.pagamento_id, e.aluno_id, p.mes_referencia, p.valor, p.situacao
FROM pagamentos p JOIN matriculas e ON e.matricula_id=p.matricula_id
WHERE p.situacao='atrasado';
