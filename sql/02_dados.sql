-- =====================================================================
-- Etapa 4 do roteiro: DML — INSERT (carga inicial de dados fictícios)
-- Datas relativas a CURDATE() para o cardápio estar sempre "atual".
-- =====================================================================
USE refeitorio_ifs;

INSERT INTO curso (nome, modalidade) VALUES
  ('Técnico Integrado em Desenvolvimento de Sistemas', 'INTEGRADO'),
  ('Técnico Subsequente em Informática',               'SUBSEQUENTE'),
  ('Técnico Integrado em Agroindústria',               'INTEGRADO');

INSERT INTO aluno (matricula, nome, email, turno, id_curso) VALUES
  ('2026101001', 'Ana Beatriz Santos',  'ana.santos@academico.ifs.edu.br',   'MATUTINO',   1),
  ('2026101002', 'Bruno Costa Lima',    'bruno.lima@academico.ifs.edu.br',   'MATUTINO',   1),
  ('2026101003', 'Carla Menezes',       'carla.menezes@academico.ifs.edu.br','VESPERTINO', 3),
  ('2026201004', 'Diego Araújo',        'diego.araujo@academico.ifs.edu.br', 'NOTURNO',    2),
  ('2026201005', 'Eduarda Nascimento',  'eduarda.n@academico.ifs.edu.br',    'NOTURNO',    2),
  ('2026101006', 'Felipe Oliveira',     'felipe.o@academico.ifs.edu.br',     'VESPERTINO', 3);

INSERT INTO cartao_refeitorio (matricula, codigo, emitido_em) VALUES
  ('2026101001', 'TB-0001', '2026-02-10'),
  ('2026101002', 'TB-0002', '2026-02-10'),
  ('2026101003', 'TB-0003', '2026-02-11'),
  ('2026201004', 'TB-0004', '2026-02-12'),
  ('2026201005', 'TB-0005', '2026-02-12');
  -- Felipe ainda não tem cartão (útil para testar LEFT JOIN)

INSERT INTO alimento (nome, categoria, contem_gluten, contem_lactose) VALUES
  ('Frango assado',         'PRATO_PRINCIPAL', FALSE, FALSE),  -- 1
  ('Carne de sol acebolada','PRATO_PRINCIPAL', FALSE, FALSE),  -- 2
  ('Peixe ao molho',        'PRATO_PRINCIPAL', FALSE, TRUE),   -- 3
  ('Arroz branco',          'ACOMPANHAMENTO',  FALSE, FALSE),  -- 4
  ('Feijão carioca',        'ACOMPANHAMENTO',  FALSE, FALSE),  -- 5
  ('Macarrão',              'ACOMPANHAMENTO',  TRUE,  FALSE),  -- 6
  ('Cuscuz de milho',       'ACOMPANHAMENTO',  FALSE, FALSE),  -- 7
  ('Salada de alface e tomate','SALADA',       FALSE, FALSE),  -- 8
  ('Vinagrete',             'SALADA',          FALSE, FALSE),  -- 9
  ('Banana',                'SOBREMESA',       FALSE, FALSE),  -- 10
  ('Doce de leite',         'SOBREMESA',       FALSE, TRUE),   -- 11
  ('Suco de caju',          'BEBIDA',          FALSE, FALSE);  -- 12

INSERT INTO cardapio (data_refeicao, tipo, vagas_total, vagas_disponiveis) VALUES
  (CURDATE(),                     'ALMOCO', 300, 300),  -- 1
  (CURDATE(),                     'JANTAR',   3,   3),  -- 2 (poucas vagas: teste de lotação)
  (CURDATE() + INTERVAL 1 DAY,    'ALMOCO', 300, 300),  -- 3
  (CURDATE() + INTERVAL 1 DAY,    'JANTAR', 120, 120),  -- 4
  (CURDATE() + INTERVAL 2 DAY,    'ALMOCO', 300, 300);  -- 5

INSERT INTO cardapio_alimento (id_cardapio, id_alimento) VALUES
  (1,1),(1,4),(1,5),(1,8),(1,10),(1,12),
  (2,7),(2,2),(2,9),(2,12),
  (3,3),(3,4),(3,5),(3,8),(3,11),
  (4,6),(4,1),(4,9),(4,12),
  (5,2),(5,4),(5,5),(5,8),(5,10);

-- Reservas iniciais (já descontando as vagas para manter consistência)
INSERT INTO reserva (matricula, id_cardapio, status) VALUES
  ('2026101001', 1, 'CONSUMIDA'),
  ('2026101002', 1, 'RESERVADA'),
  ('2026101003', 1, 'CANCELADA'),
  ('2026201004', 2, 'RESERVADA'),
  ('2026201005', 2, 'RESERVADA');

UPDATE cardapio SET vagas_disponiveis = vagas_disponiveis - 2 WHERE id_cardapio = 1; -- canceladas não ocupam vaga
UPDATE cardapio SET vagas_disponiveis = vagas_disponiveis - 2 WHERE id_cardapio = 2;