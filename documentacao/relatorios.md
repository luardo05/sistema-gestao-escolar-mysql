# Relatórios gerenciais

Cada consulta utiliza dados fictícios. O conceito indica como o resultado é produzido.

## 1. Secretaria — Alunos por curso

- Conceito e método: JOIN e COUNT DISTINCT.
- Resultado esperado: Uma linha por curso com total de alunos distintos.

```sql
SELECT c.nome, COUNT(DISTINCT e.aluno_id) AS total FROM cursos c LEFT JOIN turmas cl ON cl.curso_id=c.curso_id LEFT JOIN matriculas e ON e.turma_id=cl.turma_id GROUP BY c.curso_id,c.nome;
```

## 2. Secretaria — Alunos sem matrícula

- Conceito e método: LEFT JOIN e IS NULL.
- Resultado esperado: Cadastros sem vínculo em matriculas; a amostra pode retornar zero linhas.

```sql
SELECT s.aluno_id,s.nome_completo FROM alunos s LEFT JOIN matriculas e ON e.aluno_id=s.aluno_id WHERE e.matricula_id IS NULL;
```

## 3. Secretaria — Matrículas por ano

- Conceito e método: GROUP BY.
- Resultado esperado: Total de matrículas em cada ano.

```sql
SELECT ano_letivo,COUNT(*) AS total FROM matriculas GROUP BY ano_letivo;
```

## 4. Secretaria — Turmas por curso

- Conceito e método: LEFT JOIN.
- Resultado esperado: Cursos e respectivas turmas, inclusive cursos sem turma.

```sql
SELECT c.nome,cl.codigo FROM cursos c LEFT JOIN turmas cl ON cl.curso_id=c.curso_id ORDER BY c.nome,cl.codigo;
```

## 5. Coordenação — Média por turma

- Conceito e método: AVG.
- Resultado esperado: Uma média de notas por turma.

```sql
SELECT cl.codigo,AVG(g.nota) AS media_notas FROM turmas cl JOIN notas g ON g.turma_id=cl.turma_id GROUP BY cl.turma_id,cl.codigo;
```

## 6. Coordenação — Alunos abaixo de seis

- Conceito e método: HAVING.
- Resultado esperado: Alunos cuja média geral é inferior a seis.

```sql
SELECT s.aluno_id,s.nome_completo,AVG(g.nota) AS media_notas FROM alunos s JOIN matriculas e ON e.aluno_id=s.aluno_id JOIN notas g ON g.matricula_id=e.matricula_id GROUP BY s.aluno_id,s.nome_completo HAVING AVG(g.nota)<6;
```

## 7. Coordenação — Disciplinas com maior reprovação

- Conceito e método: CASE e SUM.
- Resultado esperado: Proporção de notas abaixo de seis por disciplina; não representa reprovação final.

```sql
SELECT s.nome,AVG(CASE WHEN g.nota<6 THEN 1 ELSE 0 END) AS taxa_revisao FROM disciplinas s JOIN turma_disciplinas cs ON cs.disciplina_id=s.disciplina_id JOIN notas g ON g.turma_disciplina_id=cs.turma_disciplina_id GROUP BY s.disciplina_id,s.nome ORDER BY taxa_revisao DESC;
```

## 8. Coordenação — Frequência por aluno

- Conceito e método: AVG e JOIN.
- Resultado esperado: Proporção de presenças por aluno.

```sql
SELECT e.aluno_id,AVG(a.presente) AS taxa_frequencia FROM matriculas e JOIN frequencias a ON a.matricula_id=e.matricula_id GROUP BY e.aluno_id;
```

## 9. Financeiro — Pagamentos atrasados

- Conceito e método: VIEW.
- Resultado esperado: Pagamentos marcados como atrasado na base de exemplo.

```sql
SELECT * FROM pagamentos_atrasados;
```

## 10. Financeiro — Receita recebida por ano

- Conceito e método: SUM.
- Resultado esperado: Valor pago em cada ano acadêmico.

```sql
SELECT e.ano_letivo,SUM(p.valor) AS receita FROM pagamentos p JOIN matriculas e ON e.matricula_id=p.matricula_id WHERE p.situacao='pago' GROUP BY e.ano_letivo;
```

## 11. Financeiro — Valores por situação

- Conceito e método: GROUP BY.
- Resultado esperado: Total financeiro por situação registrada.

```sql
SELECT situacao,SUM(valor) AS total FROM pagamentos GROUP BY situacao;
```

## 12. RH — Disciplinas por professor

- Conceito e método: COUNT DISTINCT.
- Resultado esperado: Quantidade de disciplinas distintas por professor.

```sql
SELECT t.professor_id,t.nome_completo,COUNT(DISTINCT cs.disciplina_id) AS disciplinas FROM professores t LEFT JOIN turma_disciplinas cs ON cs.professor_id=t.professor_id GROUP BY t.professor_id,t.nome_completo ORDER BY disciplinas DESC;
```

## 13. RH — Distribuição de turmas

- Conceito e método: COUNT.
- Resultado esperado: Quantidade de turmas atribuídas a cada professor.

```sql
SELECT t.professor_id,t.nome_completo,COUNT(DISTINCT cs.turma_id) AS turmas FROM professores t LEFT JOIN turma_disciplinas cs ON cs.professor_id=t.professor_id GROUP BY t.professor_id,t.nome_completo;
```

## 14. Diretoria — Desempenho por curso

- Conceito e método: Múltiplos JOINs.
- Resultado esperado: Média das notas agrupada por curso.

```sql
SELECT c.nome,AVG(g.nota) AS media_notas FROM cursos c JOIN turmas cl ON cl.curso_id=c.curso_id JOIN notas g ON g.turma_id=cl.turma_id GROUP BY c.curso_id,c.nome;
```

## 15. Diretoria — Cinco melhores por curso

- Conceito e método: DENSE_RANK.
- Resultado esperado: Cinco posições por curso, incluindo empates.

```sql
WITH classificacao AS (SELECT cl.curso_id,e.aluno_id,AVG(g.nota) AS media_notas,DENSE_RANK() OVER(PARTITION BY cl.curso_id ORDER BY AVG(g.nota) DESC) AS pos FROM turmas cl JOIN matriculas e ON e.turma_id=cl.turma_id JOIN notas g ON g.matricula_id=e.matricula_id GROUP BY cl.curso_id,e.aluno_id) SELECT * FROM classificacao WHERE pos<=5 ORDER BY curso_id,pos;
```
