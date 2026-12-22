# Notas de estudo

## 1. Fundamentos

CREATE TABLE define uma estrutura. A chave primária identifica uma linha, NOT NULL exige um valor e UNIQUE impede duplicatas nas colunas indicadas. WHERE filtra linhas, ORDER BY ordena e LIMIT restringe a quantidade de resultados.

Experimente listar alunos cujos nomes começam com uma letra escolhida. O SQL padrão cobre criação e filtragem de tabelas. O MySQL acrescenta recursos como AUTO_INCREMENT e LIMIT. O SQL do ABAP consulta tabelas do Dicionário e recebe resultados em variáveis ABAP. Variáveis hospedeiras modernas usam o prefixo @.

## 2. Consultas

JOIN conecta linhas relacionadas. LEFT JOIN preserva linhas da esquerda mesmo sem correspondência. GROUP BY forma grupos e HAVING filtra os grupos resultantes.

Experimente encontrar cursos com mais de 15 alunos distintos. No ABAP SQL, INTO TABLE recebe múltiplas linhas em uma tabela interna. As expressões disponíveis dependem da versão.

## 3. Rotinas do banco

Visões nomeiam consultas reutilizáveis. Procedimentos agrupam operações e podem usar parâmetros IN, OUT e INOUT. Funções retornam um valor. Gatilhos são executados em eventos de tabela. Transações agrupam alterações e ROLLBACK desfaz mudanças ainda não confirmadas.

Experimente chamar media_aluno para outro aluno. O MySQL usa DELIMITER no cliente para definir rotinas com várias instruções. O SQL do ABAP não usa esse comando e as aplicações ABAP seguem suas convenções de transação, incluindo a unidade lógica de trabalho SAP.

## 4. Relatórios

Relatórios combinam junções e agregações para responder a perguntas operacionais. Funções de janela permitem classificar alunos por curso.

Experimente alterar o limite de classificação de cinco para três e compare os empates. Os conceitos também se aplicam ao SQL do ABAP, conforme o suporte da versão. Entidades CDS são outra opção para relatórios.

## Referências

- [SAP ABAP SQL SELECT](https://help.sap.com/docs/abap-cloud/abap-keyword/abapselect.html)
- [Variáveis hospedeiras SAP](https://help.sap.com/docs/abap-cloud/abap-keywords-standard-abap/abap-sql-dobj)
