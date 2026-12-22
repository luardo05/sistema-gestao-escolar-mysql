# Modelo do banco

Alunos se matriculam em turmas por meio de matriculas. Cada turma pertence
a um curso. A tabela turma_disciplinas associa disciplinas e professores às
turmas. Notas e frequencias referenciam uma matrícula e uma disciplina da
mesma turma por meio de chaves estrangeiras compostas. Pagamentos pertencem
às matrículas.

```mermaid
erDiagram
 cursos ||--o{ turmas : contem
 alunos ||--o{ matriculas : possui
 turmas ||--o{ matriculas : recebe
 turmas ||--o{ turma_disciplinas : oferece
 disciplinas ||--o{ turma_disciplinas : identifica
 professores ||--o{ turma_disciplinas : ministra
 matriculas ||--o{ notas : recebe
 turma_disciplinas ||--o{ notas : avalia
 matriculas ||--o{ frequencias : registra
 turma_disciplinas ||--o{ frequencias : acompanha
 matriculas ||--o{ pagamentos : gera
```
