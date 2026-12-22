USE gerenciamento_escolar;
CREATE TABLE alunos (
 aluno_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nome_completo VARCHAR(120) NOT NULL,
 data_nascimento DATE NOT NULL,
 email VARCHAR(254) NOT NULL UNIQUE,
 criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE professores (
 professor_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nome_completo VARCHAR(120) NOT NULL,
 email VARCHAR(254) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE cursos (
 curso_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nome VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE disciplinas (
 disciplina_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nome VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE turmas (
 turma_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 codigo VARCHAR(30) NOT NULL UNIQUE,
 curso_id INT UNSIGNED NOT NULL,
 FOREIGN KEY (curso_id) REFERENCES cursos(curso_id)
) ENGINE=InnoDB;
CREATE TABLE matriculas (
 matricula_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 aluno_id INT UNSIGNED NOT NULL,
 turma_id INT UNSIGNED NOT NULL,
 ano_letivo SMALLINT UNSIGNED NOT NULL,
 data_matricula DATE NOT NULL,
 UNIQUE (aluno_id, turma_id, ano_letivo),
 UNIQUE (matricula_id, turma_id),
 FOREIGN KEY (aluno_id) REFERENCES alunos(aluno_id),
 FOREIGN KEY (turma_id) REFERENCES turmas(turma_id)
) ENGINE=InnoDB;
CREATE TABLE turma_disciplinas (
 turma_disciplina_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 turma_id INT UNSIGNED NOT NULL,
 disciplina_id INT UNSIGNED NOT NULL,
 professor_id INT UNSIGNED NOT NULL,
 UNIQUE (turma_id, disciplina_id),
 UNIQUE (turma_disciplina_id, turma_id),
 FOREIGN KEY (turma_id) REFERENCES turmas(turma_id),
 FOREIGN KEY (disciplina_id) REFERENCES disciplinas(disciplina_id),
 FOREIGN KEY (professor_id) REFERENCES professores(professor_id)
) ENGINE=InnoDB;
CREATE TABLE notas (
 nota_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 matricula_id INT UNSIGNED NOT NULL,
 turma_id INT UNSIGNED NOT NULL,
 turma_disciplina_id INT UNSIGNED NOT NULL,
 avaliacao VARCHAR(40) NOT NULL,
 nota DECIMAL(4,2) NOT NULL CHECK (nota BETWEEN 0 AND 10),
 UNIQUE (matricula_id, turma_disciplina_id, avaliacao),
 FOREIGN KEY (matricula_id, turma_id) REFERENCES matriculas(matricula_id, turma_id),
 FOREIGN KEY (turma_disciplina_id, turma_id) REFERENCES turma_disciplinas(turma_disciplina_id, turma_id)
) ENGINE=InnoDB;
CREATE TABLE frequencias (
 frequencia_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 matricula_id INT UNSIGNED NOT NULL,
 turma_id INT UNSIGNED NOT NULL,
 turma_disciplina_id INT UNSIGNED NOT NULL,
 data_aula DATE NOT NULL,
 presente BOOLEAN NOT NULL CHECK (presente IN (0,1)),
 UNIQUE (matricula_id, turma_disciplina_id, data_aula),
 FOREIGN KEY (matricula_id, turma_id) REFERENCES matriculas(matricula_id, turma_id),
 FOREIGN KEY (turma_disciplina_id, turma_id) REFERENCES turma_disciplinas(turma_disciplina_id, turma_id)
) ENGINE=InnoDB;
CREATE TABLE pagamentos (
 pagamento_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 matricula_id INT UNSIGNED NOT NULL,
 mes_referencia DATE NOT NULL,
 valor DECIMAL(10,2) NOT NULL CHECK (valor > 0),
 situacao ENUM('pago','pendente','atrasado') NOT NULL DEFAULT 'pendente',
 data_pagamento DATE NULL,
 UNIQUE (matricula_id, mes_referencia),
 CHECK ((situacao = 'pago' AND data_pagamento IS NOT NULL) OR
        (situacao <> 'pago' AND data_pagamento IS NULL)),
 FOREIGN KEY (matricula_id) REFERENCES matriculas(matricula_id)
) ENGINE=InnoDB;
CREATE TABLE auditoria_notas (
 auditoria_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nota_id INT UNSIGNED NOT NULL,
 nota_anterior DECIMAL(4,2) NOT NULL,
 nota_nova DECIMAL(4,2) NOT NULL,
 alterado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE auditoria_pagamentos (
 auditoria_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 pagamento_id INT UNSIGNED NOT NULL,
 situacao_anterior VARCHAR(20) NOT NULL,
 situacao_nova VARCHAR(20) NOT NULL,
 alterado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
