# Sistema de Gestão Escolar com MySQL

Projeto de portfólio de banco de dados relacional para uma escola fictícia. Modela a gestão acadêmica e financeira, com consultas gerenciais e rotinas em SQL para demonstrar conhecimentos de MySQL.

## Visão geral

A solução reúne alunos, professores, cursos, disciplinas, turmas, matrículas, notas, frequência e pagamentos. Os dados são fictícios e permitem explorar cenários de secretaria, coordenação, financeiro e diretoria.

- **Banco:** MySQL 8.0.16 ou superior, com InnoDB.
- **Ferramenta:** MySQL Workbench.
- **Recursos:** chaves estrangeiras, visões, funções, procedimentos armazenados, gatilhos, transações e índices.
- **Dados de exemplo:** 150 alunos, 20 professores, 8 cursos, 25 disciplinas, 15 turmas, 300 matrículas, 600 notas, 1.200 registros de frequência e 300 pagamentos.
- **Análises:** 15 relatórios gerenciais.

## Organização

```text
sql/             Scripts numerados de criação, dados e consultas
documentacao/    Modelo, regras de negócio, relatórios e estudos
consultas.sql     Exemplos consolidados para exploração
```

## Modelo de dados

Alunos se vinculam às turmas por meio de matrículas. Cada turma pertence a um curso. A tabela turma_disciplinas associa disciplinas e professores às turmas. Chaves estrangeiras compostas mantêm notas e frequências vinculadas à turma da matrícula. Os pagamentos pertencem às matrículas.

Consulte o [modelo do banco](documentacao/modelo_banco.md) e as [regras de negócio](documentacao/regras_negocio.md).

## Como executar

1. Abra uma conexão local no MySQL Workbench.
2. Em uma instalação de estudo com banco vazio, abra e execute os scripts de `sql/` de **01 a 08**, na ordem numérica.
3. Explore os scripts **09 a 12** para consultas e relatórios.
4. Execute **13** em uma sessão dedicada para estudar transações. O exemplo desfaz as alterações.
5. Execute **14** para comparar planos de execução. A criação do índice deve ocorrer uma vez.

A criação de rotinas exige privilégios adequados no servidor. Os scripts de criação de tabelas e carga de dados pressupõem uma base vazia. O arquivo `consultas.sql` reúne exemplos de exploração após a instalação e também inclui a criação do índice.

## Exemplos

```sql
USE gerenciamento_escolar;
SELECT * FROM medias_alunos ORDER BY media_notas DESC LIMIT 10;
CALL historico_aluno(1);
CALL media_aluno(1, @media);
SELECT @media, situacao_academica(@media);
```

O gatilho de atualização de notas registra valores anteriores e novos em `auditoria_notas`. Os gatilhos de pagamentos registram criação e mudanças de situação.

## Relatórios e documentação

- [Relatórios gerenciais](documentacao/relatorios.md) — consultas e resultados esperados.
- [Notas de estudo](documentacao/notas_estudo.md) — fundamentos de SQL e comparação com ABAP.
- [Contagens no Workbench](imagens/contagens.jpg)
- [Auditoria de notas](imagens/auditoria_notas.jpg)
- [Plano de execução com índice](imagens/plano_indice.jpg)

## Licença

Projeto educacional independente, sob a licença MIT. Consulte [LICENSE](LICENSE).
