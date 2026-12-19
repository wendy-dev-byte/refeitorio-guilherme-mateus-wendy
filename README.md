🍽️ Refeitório IFS · Campus Tobias Barreto

Sistema completo de gerenciamento de cardápios, controle de vagas, reservas de refeições e painel administrativo para o refeitório do IFS Campus Tobias Barreto, desenvolvido na disciplina de Banco de Dados sob orientação do Prof. Eber Santana.
Equipe: Guilherme Hernandes Cavalcante, Mateus de Jesus Gonçalves e Wendy Christ do Nascimento Barbosa
Turma: 2ºDS · Ano: 2026
🔗 Demonstração online (PWA): https://wendy-dev-byte.github.io/refeitorio-guilherme-mateus-wendy/

✨ Funcionalidades Principais

• Cardápio Dinâmico: Exibição das refeições do dia e próximos dias com barra de disponibilidade de vagas em tempo real e selos de alergênicos (glúten e lactose).
• Controle de Reservas com Transação (ACID): Reserva e cancelamento protegidos por transações SQL (BEGIN / COMMIT / ROLLBACK), impedindo que a lotação seja ultrapassada mesmo com acessos simultâneos.
• Painel da Gestão: Relatório consolidado por refeição com contagem de vagas totais, disponíveis, reservadas, consumidas e canceladas.
• Progressive Web App (PWA): Instalável no celular e desktop via manifest.webmanifest, com estratégia Cache First para a interface e Network First para a API, além de fallback offline (offline.html).

⭐ Diferenciais Implementados (Todos os 5 Desafios Extras)

1. 🥗 Alerta de Restrições Alimentares: Tabela aluno_restricao vinculada ao perfil do estudante; ao digitar a matrícula, o sistema destaca visualmente em vermelho os pratos com glúten ou lactose incompatíveis com o aluno.
2. ⭐ Avaliação das Refeições: Tabela avaliacao com restrição CHECK (nota BETWEEN 1 AND 5) e unicidade por reserva, permitindo que o aluno dê notas e comentários apenas após o status mudar para CONSUMIDA.
3. 📷 Baixa por QR Code / Cartão: Módulo integrado ao Painel da Gestão que aceita leitura via câmera (BarcodeDetector) ou código da carteirinha (TB-XXXX) para dar baixa instantânea na refeição.
4. 🔐 Segurança com Usuário Dedicado: Criação do usuário app_refeitorio no MySQL com privilégios restritos (SELECT, INSERT e UPDATE), bloqueando comandos destrutivos (DROP, DELETE, ALTER) pela aplicação.
5. 🍃 Modelagem Comparativa NoSQL: Estruturação equivalente do cardápio em formato de documento JSON (sql/desafio_nosql.json), contrastando a normalização relacional (3FN) com a desnormalização orientada a documentos.

🛠️ Tecnologias Utilizadas

• Banco de Dados: MySQL / MariaDB (InnoDB, 9 tabelas, PK, FK, UNIQUE, CHECK, ENUM, transações ACID).
• Back-end: PHP 8+ com PDO, prepared statements (proteção contra SQL Injection) e respostas padronizadas em JSON.
• Front-end: HTML5 semântico, CSS3 responsivo (variáveis CSS) e JavaScript ES6+ (fetch API e localStorage).
• PWA: Service Worker (sw.js) e Web App Manifest.

🚀 Como Rodar o Sistema Completo (Localmente via XAMPP)

1. Instale o XAMPP e inicie os serviços Apache e MySQL.
2. Clone ou copie esta pasta para dentro do diretório htdocs com o nome refeitorio-guilherme-mateus-wendy.
3. Acesse http://localhost/phpmyadmin e execute os scripts da pasta sql/ na seguinte ordem:
	• sql/01_schema.sql (cria o banco refeitorio_ifs e as 7 tabelas base)
	• sql/02_dados.sql (popula cursos, alunos, cartões, alimentos e cardápios fictícios)
	• sql/05_desafios_extras.sql (cria 
• 2026101002 — Bruno Costa Lima (possui cartão TB-0002, restrição a glúten e reserva ativa para testar baixa na Gestão)