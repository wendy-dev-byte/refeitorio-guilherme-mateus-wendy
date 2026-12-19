🍽️ Refeitório IFS · Campus Tobias Barreto

Sistema de gerenciamento de cardápios, controle de vagas, reservas de refeições e painel administrativo para o refeitório do IFS Campus Tobias Barreto, desenvolvido na disciplina de Banco de Dados sob orientação do Prof. Eber Santana.
• Equipe: Guilherme Hernandes Cavalcante, Mateus de Jesus Gonçalves e Wendy Christ do Nascimento Barbosa
• Turma: 2ºDS · Ano: 2026
• Demonstração online (PWA): https://wendy-dev-byte.github.io/refeitorio-guilherme-mateus-wendy/

✨ Funcionalidades Principais

• Cardápio Dinâmico: Exibição das refeições do dia e próximos dias com barra de disponibilidade de vagas e selos de alergênicos (glúten e lactose).
• Controle de Reservas (ACID): Reserva e cancelamento protegidos por transações SQL (BEGIN / COMMIT / ROLLBACK), impedindo estourar a lotação mesmo com acessos simultâneos.
• Painel da Gestão: Relatório consolidado por refeição com contagem de vagas totais, disponíveis, reservadas, consumidas e canceladas.
• Progressive Web App (PWA): Instalável no celular e desktop via manifest.webmanifest, com cache inteligente (sw.js) e tela offline (offline.html).

⭐ Desafios Extras Implementados


Desafio	O que foi implementado
🥗 Restrições alimentares
	Tabela aluno_restricao vinculada ao aluno; ao entrar com a matrícula, pratos com glúten ou lactose incompatíveis acendem alerta vermelho no cardápio.
⭐ Avaliação da refeição
	Tabela avaliacao com CHECK (nota BETWEEN 1 AND 5) e UNIQUE (id_reserva), liberando nota e comentário apenas após o status CONSUMIDA.
📷 Baixa por QR Code
	Leitor via câmera (BarcodeDetector) ou código do cartão (TB-XXXX) no Painel da Gestão para registrar consumo na hora.
🔐 Usuário dedicado
	Usuário app_refeitorio no MySQL com privilégios restritos (SELECT, INSERT, UPDATE), bloqueando DROP, DELETE e ALTER.
🍃 Versão NoSQL
	Modelagem comparativa do cardápio em documento JSON (sql/desafio_nosql.json), contrastando 3FN relacional com documento embutido.

⭐ Desafios Extras ImplementadosExport to Sheets

🛠️ Tecnologias Utilizadas

• Banco de Dados: MySQL / MariaDB (InnoDB, 9 tabelas, PK, FK, UNIQUE, CHECK, ENUM, transações ACID)
• Back-end: PHP 8+ com PDO, prepared statements e API REST em JSON
• Front-end: HTML5 semântico, CSS3 responsivo e JavaScript ES6+ (fetch e localStorage)
• PWA: Service Worker (sw.js) e Web App Manifest (manifest.webmanifest)

🚀 Como Rodar Localmente (XAMPP)

1. Instale o XAMPP e inicie os serviços Apache e MySQL.
2. Coloque esta pasta dentro de htdocs com o nome refeitorio-guilherme-mateus-wendy.
3. Abra http://localhost/phpmyadmin e importe os scripts da pasta sql/ nesta ordem:
	• sql/01_schema.sql — cria o banco refeitorio_ifs e as 7 tabelas principais
	• sql/02_dados.sql — insere cursos, alunos, cartões, alimentos e cardápios fictícios
	• sql/05_desafios_extras.sql — cria aluno_restricao, avaliacao e o usuário app_refeitorio
4. Acesse no navegador: http://localhost/refeitorio-guilherme-mateus-wendy/

🧪 Matrículas para Teste


Matrícula	Aluno	Cenário de teste
2026101001
	Ana Beatriz Santos	Cartão TB-0001, restrição a lactose e reserva consumida (testar avaliação)
2026101002
	Bruno Costa Lima	Cartão TB-0002, restrição a glúten e reserva ativa (testar baixa na Gestão)
2026101006
	Felipe Oliveira	Aluno sem carteirinha emitida

🧪 Matrículas para TesteExport to Sheets

📌 Observações

• No GitHub Pages, o sistema entra automaticamente em modo demonstração (somente leitura, sem PHP/MySQL), lendo os dados de demo/.
• Todos os dados de alunos, matrículas e e-mails cadastrados no banco são fictícios, utilizados apenas para fins didáticos.