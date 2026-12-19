USE refeitorio_ifs;

-- =====================================================================
-- TRANSAÇÃO DE RESERVA (é exatamente o que a API PHP faz)
-- Ou as DUAS operações acontecem, ou NENHUMA (Atomicidade).
-- =====================================================================
START TRANSACTION;
  -- 1) tenta ocupar uma vaga (só se ainda houver vaga)
  UPDATE cardapio
     SET vagas_disponiveis = vagas_disponiveis - 1
   WHERE id_cardapio = 3 AND vagas_disponiveis > 0;
  -- 2) registra a reserva
  INSERT INTO reserva (matricula, id_cardapio) VALUES ('2026101006', 3);
COMMIT;

-- =====================================================================
-- ROLLBACK: simulando um erro no meio do caminho
-- =====================================================================
START TRANSACTION;
  UPDATE cardapio SET vagas_disponiveis = vagas_disponiveis - 1 WHERE id_cardapio = 4;
  SELECT vagas_disponiveis FROM cardapio WHERE id_cardapio = 4;  -- 119 (só nesta sessão)
ROLLBACK;
SELECT vagas_disponiveis FROM cardapio WHERE id_cardapio = 4;    -- voltou a 120