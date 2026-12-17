SELECT nome, turno          -- quais colunas
FROM aluno                  -- de qual tabela
WHERE turno = 'NOTURNO'     -- quais linhas (filtro)
ORDER BY nome;              -- em que ordem

SELECT a.nome AS aluno, c.nome AS curso
FROM aluno a
JOIN curso c ON c.id_curso = a.id_curso   -- FK = PK
ORDER BY a.nome;