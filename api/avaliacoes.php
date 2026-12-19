<?php
declare(strict_types=1);
require __DIR__ . '/conexao.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    responder(405, ['erro' => 'Método não permitido.']);
}

$dados      = corpoJson();
$matricula  = trim((string) ($dados['matricula'] ?? ''));
$idReserva  = (int) ($dados['id_reserva'] ?? 0);
$nota       = (int) ($dados['nota'] ?? 0);
$comentario = trim((string) ($dados['comentario'] ?? ''));

if (!matriculaValida($matricula) || $idReserva <= 0 || $nota < 1 || $nota > 5) {
    responder(400, ['erro' => 'Nota deve ser entre 1 e 5.']);
}

$pdo = conectar();

// Garante que a reserva pertence ao aluno e já foi CONSUMIDA
$stmt = $pdo->prepare(
    "SELECT id_reserva FROM reserva
     WHERE id_reserva = :id AND matricula = :m AND status = 'CONSUMIDA'"
);
$stmt->execute([':id' => $idReserva, ':m' => $matricula]);
if (!$stmt->fetch()) {
    responder(403, ['erro' => 'Só é possível avaliar reservas já consumidas pelo próprio aluno.']);
}

try {
    $ins = $pdo->prepare(
        "INSERT INTO avaliacao (id_reserva, nota, comentario) VALUES (:id, :n, :c)"
    );
    $ins->execute([
        ':id' => $idReserva,
        ':n'  => $nota,
        ':c'  => $comentario !== '' ? $comentario : null
    ]);
    responder(201, ['mensagem' => 'Avaliação registrada! Obrigado pelo feedback.']);
} catch (PDOException $e) {
    if ($e->getCode() === '23000') {
        responder(409, ['erro' => 'Você já avaliou esta refeição.']);
    }
    responder(500, ['erro' => 'Erro ao salvar avaliação.']);
}
