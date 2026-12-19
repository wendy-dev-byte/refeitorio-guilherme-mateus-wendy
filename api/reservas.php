<?php
declare(strict_types=1);
require __DIR__ . '/conexao.php';

$pdo = conectar();

// ---------------------------------------------------------------- GET
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $matricula = $_GET['matricula'] ?? '';
    if (!matriculaValida($matricula)) {
        responder(400, ['erro' => 'Matrícula inválida.']);
    }
    $stmt = $pdo->prepare(
        "SELECT r.id_reserva, r.status, r.criada_em,
                ca.id_cardapio, ca.data_refeicao, ca.tipo,
                av.nota AS avaliacao_nota, av.comentario AS avaliacao_comentario
         FROM reserva r
         JOIN cardapio ca      ON ca.id_cardapio = r.id_cardapio
         LEFT JOIN avaliacao av ON av.id_reserva  = r.id_reserva
         WHERE r.matricula = :m
         ORDER BY ca.data_refeicao DESC, ca.tipo"
    );
    $stmt->execute([':m' => $matricula]);
    responder(200, $stmt->fetchAll());
}

// --------------------------------------------------------------- POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    responder(405, ['erro' => 'Método não permitido.']);
}

$dados      = corpoJson();
$acao       = $dados['acao'] ?? '';
$matricula  = trim((string) ($dados['matricula'] ?? ''));
$codigo     = trim((string) ($dados['codigo_cartao'] ?? ''));
$idCardapio = (int) ($dados['id_cardapio'] ?? 0);

// Se veio código do cartão (ex.: TB-0001 do QR Code), descobre a matrícula
if ($acao === 'consumir' && $codigo !== '' && $matricula === '') {
    $stmt = $pdo->prepare("SELECT matricula FROM cartao_refeitorio WHERE codigo = :cod");
    $stmt->execute([':cod' => strtoupper($codigo)]);
    $matricula = (string) ($stmt->fetchColumn() ?: '');
    if ($matricula === '') {
        responder(404, ['erro' => 'Cartão não encontrado no sistema.']);
    }
}

if (!matriculaValida($matricula) || $idCardapio <= 0) {
    responder(400, ['erro' => 'Dados incompletos ou inválidos.']);
}

try {
    $pdo->beginTransaction();

    if ($acao === 'reservar') {
        $stmt = $pdo->prepare(
            "UPDATE cardapio SET vagas_disponiveis = vagas_disponiveis - 1
             WHERE id_cardapio = :c AND vagas_disponiveis > 0
               AND data_refeicao >= CURDATE()"
        );
        $stmt->execute([':c' => $idCardapio]);
        if ($stmt->rowCount() === 0) {
            $pdo->rollBack();
            responder(409, ['erro' => 'Refeição esgotada ou indisponível.']);
        }

        $stmt = $pdo->prepare(
            "INSERT INTO reserva (matricula, id_cardapio) VALUES (:m, :c)
             ON DUPLICATE KEY UPDATE
               status = IF(status = 'CANCELADA', 'RESERVADA', status)"
        );
        $stmt->execute([':m' => $matricula, ':c' => $idCardapio]);

        if ($stmt->rowCount() === 0) {
            $pdo->rollBack();
            responder(409, ['erro' => 'Você já reservou esta refeição.']);
        }
        $pdo->commit();
        responder(201, ['mensagem' => 'Reserva confirmada!']);
    }

    if ($acao === 'cancelar' || $acao === 'consumir') {
        $novo = $acao === 'cancelar' ? 'CANCELADA' : 'CONSUMIDA';
        $stmt = $pdo->prepare(
            "UPDATE reserva SET status = :s
             WHERE matricula = :m AND id_cardapio = :c AND status = 'RESERVADA'"
        );
        $stmt->execute([':s' => $novo, ':m' => $matricula, ':c' => $idCardapio]);
        if ($stmt->rowCount() === 0) {
            $pdo->rollBack();
            responder(404, ['erro' => 'Reserva ativa não encontrada para este aluno/refeição.']);
        }
        if ($acao === 'cancelar') {
            $pdo->prepare("UPDATE cardapio SET vagas_disponiveis = vagas_disponiveis + 1
                           WHERE id_cardapio = :c")->execute([':c' => $idCardapio]);
        }
        $pdo->commit();
        responder(200, ['mensagem' => $acao === 'cancelar' ? 'Reserva cancelada.' : 'Baixa registrada! Refeição consumida.']);
    }

    $pdo->rollBack();
    responder(400, ['erro' => 'Ação desconhecida.']);
} catch (PDOException $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    $codigoErro = $e->getCode() === '23000' ? 422 : 500;
    responder($codigoErro, ['erro' => $codigoErro === 422
        ? 'Matrícula não cadastrada no sistema.'
        : 'Erro interno no banco de dados.']);
}
