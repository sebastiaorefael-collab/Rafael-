Duas tabelas relacionadas: cursos (1) -> alunos (N)

CREATE TABLE cursos (
    id_curso   INTEGER PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL UNIQUE,
    duracao_anos INTEGER NOT NULL
);

CREATE TABLE alunos (
    id_aluno   INTEGER PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    id_curso   INTEGER NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

INSERT INTO cursos (id_curso, nome, duracao_anos) VALUES
    (1, 'Informática', 4),
    (2, 'Contabilidade', 4);

INSERT INTO alunos (id_aluno, nome, data_nascimento, id_curso) VALUES
    (1, 'Ana',    '2008-03-12', 1),
    (2, 'Bruno',  '2007-11-02', 1),
    (3, 'Carla',  '2008-06-25', ),
SELECT a.nome AS aluno, c.nome AS curso
FROM alunos a
JOIN cursos c ON c.id_curso = a.id_curso;
