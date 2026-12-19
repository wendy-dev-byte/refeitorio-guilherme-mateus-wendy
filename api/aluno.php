<?php
declare(strict_types=1);
require __DIR__ . '/conexao.php';

$matricula = $_GET['matricula'] ?? '';
if (!matriculaValida($matricula)) {
    responder(400, ['erro' => 'Matrícula inválida.']);
}

$pdo = conectar();
$stmt = $pdo->prepare(
    "SELECT a.matricula, a.nome, a.turno, c.nome AS curso, ct.codigo AS cartao
     FROM aluno a
     JOIN curso c                   ON c.id_curso   = a.id_curso
     LEFT JOIN cartao_refeitorio ct ON ct.matricula = a.matricula
     WHERE a.matricula = :m"
);
$stmt->execute([':m' => $matricula]);
$aluno = $stmt->fetch();

if (!$aluno) {
    responder(404, ['erro' => 'Aluno não encontrado.']);
}

$stmtRest = $pdo->prepare("SELECT tipo FROM aluno_restricao WHERE matricula = :m");
$stmtRest->execute([':m' => $matricula]);
$aluno['restricoes'] = $stmtRest->fetchAll(PDO::FETCH_COLUMN);

responder(200, $aluno);
