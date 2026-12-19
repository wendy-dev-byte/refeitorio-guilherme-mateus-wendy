<div align="center">

# 🍽️ Refeitório IFS · Campus Tobias Barreto

**Sistema de gerenciamento de cardápios, controle de vagas, reservas e painel administrativo**

[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)](https://www.php.net/)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/docs/Web/JavaScript)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)](https://developer.mozilla.org/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css&logoColor=white)](https://developer.mozilla.org/docs/Web/CSS)
[![PWA](https://img.shields.io/badge/PWA-5A0FC8?style=for-the-badge&logo=pwa&logoColor=white)](https://developer.mozilla.org/docs/Web/Progressive_web_apps)

🔗 **[Acessar Demonstração Online (PWA)](https://wendy-dev-byte.github.io/refeitorio-guilherme-mateus-wendy/)**

</div>

---

## 👥 Equipe & Disciplina

* **Integrantes:** Guilherme Hernandes Cavalcante, Mateus de Jesus Gonçalves e Wendy Christ do Nascimento Barbosa
* **Curso / Turma:** 2ºDS · **Ano:** 2026
* **Instituição:** IFS — Campus Tobias Barreto
* **Disciplina:** Banco de Dados · **Prof.:** Eber Santana

---

## ✨ Funcionalidades Principais

* **Cardápio Dinâmico:** Exibição das refeições do dia e próximos dias com barra de disponibilidade de vagas em tempo real e selos de alergênicos (`glúten` e `lactose`).
* **Controle de Reservas com Transação (ACID):** Reserva e cancelamento protegidos por transações SQL (`BEGIN` / `COMMIT` / `ROLLBACK`), impedindo que a lotação seja ultrapassada mesmo com acessos simultâneos.
* **Painel da Gestão:** Relatório consolidado por refeição com contagem de vagas totais, disponíveis, reservadas, consumidas e canceladas.
* **Progressive Web App (PWA):** Instalável no celular e desktop via `manifest.webmanifest`, com estratégia *Cache First* para a interface, *Network First* para a API e tela de fallback (`offline.html`).

---

## ⭐ Diferenciais Implementados (5 Desafios Extras)

| Desafio | Implementação Técnica |
| :--- | :--- |
| **🥗 Restrições Alimentares** | Tabela `aluno_restricao` vinculada à matrícula; ao entrar, pratos com glúten ou lactose incompatíveis acendem alerta visual em vermelho no cardápio. |
| **⭐ Avaliação da Refeição** | Tabela `avaliacao` com `CHECK (nota BETWEEN 1 AND 5)` e unicidade por reserva, liberando nota e comentário apenas após o status `CONSUMIDA`. |
| **📷 Baixa por QR Code** | Leitor via câmera (`BarcodeDetector`) ou código da carteirinha (`TB-XXXX`) no Painel da Gestão para registrar consumo instantaneamente. |
| **🔐 Usuário Dedicado** | Usuário `app_refeitorio` no MySQL com privilégios restritos (`SELECT`, `INSERT`, `UPDATE`), bloqueando `DROP`, `DELETE` e `ALTER`. |
| **🍃 Versão NoSQL** | Modelagem comparativa do cardápio em documento JSON (`sql/desafio_nosql.json`), contrastando a normalização relacional (3FN) com documento embutido. |

---

## 🚀 Como Rodar o Sistema Completo (XAMPP)

### 1. Configurar o Servidor
1. Instale o **XAMPP** e inicie os serviços **Apache** e **MySQL**.
2. Coloque a pasta do projeto dentro de `htdocs` com o nome `refeitorio-guilherme-mateus-wendy`.

### 2. Importar o Banco de Dados
Abra `http://localhost/phpmyadmin` e execute os scripts da pasta `sql/` na seguinte ordem:

```sql
1. sql/01_schema.sql          -- Cria o banco refeitorio_ifs e as 7 tabelas base
2. sql/02_dados.sql           -- Popula cursos, alunos, cartões, alimentos e cardápios
3. sql/05_desafios_extras.sql -- Cria restrições, avaliações e o usuário app_refeitorio
```

### 3. Acessar no Navegador
Abra: **`http://localhost/refeitorio-guilherme-mateus-wendy/`**

---

## 🧪 Matrículas para Teste

| Matrícula | Aluno | Cartão | Cenário de Teste |
| :--- | :--- | :--- | :--- |
| `2026101001` | Ana Beatriz Santos | `TB-0001` | Restrição a **lactose** + reserva `CONSUMIDA` (testar avaliação) |
| `2026101002` | Bruno Costa Lima | `TB-0002` | Restrição a **glúten** + reserva `RESERVADA` (testar baixa na Gestão) |
| `2026101006` | Felipe Oliveira | *Sem cartão* | Testar aluno sem carteirinha e fazer novas reservas |

---

## 📌 Observações

* No **GitHub Pages**, o aplicativo entra automaticamente em **modo demonstração** (somente leitura, sem PHP/MySQL), carregando os dados estáticos da pasta `demo/`.
* Todos os nomes, matrículas e e-mails cadastrados no banco são **fictícios**, criados exclusivamente para fins didáticos.
