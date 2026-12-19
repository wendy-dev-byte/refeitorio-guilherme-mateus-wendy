const API = "api";
const TIPOS = { ALMOCO: "Almoço", JANTAR: "Jantar" };
const CATEGORIAS = {
  PRATO_PRINCIPAL: "Prato",
  ACOMPANHAMENTO: "Acomp.",
  SALADA: "Salada",
  SOBREMESA: "Sobremesa",
  BEBIDA: "Bebida",
};

let matricula = localStorage.getItem("matricula") || "";
let restricoesAluno = [];

const $ = (sel) => document.querySelector(sel);

function escapar(texto) {
  const div = document.createElement("div");
  div.textContent = texto ?? "";
  return div.innerHTML;
}

function formatarData(iso) {
  const [a, m, d] = iso.split("-");
  const dia = new Date(+a, m - 1, +d);
  return dia.toLocaleDateString("pt-BR", {
    weekday: "short",
    day: "2-digit",
    month: "2-digit",
  });
}

function avisar(msg, erro = false) {
  const el = $("#aviso");
  el.textContent = msg;
  el.className = "aviso mostrar" + (erro ? " erro" : "");
  clearTimeout(avisar.t);
  avisar.t = setTimeout(() => (el.className = "aviso"), 3400);
}

const DEMO =
  location.hostname.endsWith("github.io") ||
  new URLSearchParams(location.search).has("demo");

async function api(caminho, opcoes = {}) {
  if (DEMO) return apiDemo(caminho, opcoes);
  const resp = await fetch(`${API}/${caminho}`, {
    headers: { "Content-Type": "application/json" },
    ...opcoes,
  });
  const dados = await resp.json();
  if (!resp.ok) throw new Error(dados.erro || "Erro inesperado");
  return dados;
}

async function apiDemo(caminho, opcoes) {
  if (opcoes.method === "POST") {
    throw new Error(
      "Demonstração online: ações só funcionam no servidor com PHP + MySQL.",
    );
  }
  const arquivo = caminho.startsWith("reservas")
    ? "reservas.json"
    : caminho.split("?")[0].replace(".php", ".json");
  const resp = await fetch(`demo/${arquivo}`);
  if (!resp.ok)
    throw new Error("Arquivo de demonstração não encontrado: demo/" + arquivo);
  return resp.json();
}

// ---------- CARDÁPIO (com destaque de restrições) ----------
async function carregarCardapios() {
  const area = $("#lista-cardapios");
  let cardapios;
  try {
    cardapios = await api("cardapios.php");
    localStorage.setItem("cache_cardapios", JSON.stringify(cardapios));
  } catch {
    cardapios = JSON.parse(localStorage.getItem("cache_cardapios") || "[]");
    if (cardapios.length)
      avisar("Sem conexão: mostrando o último cardápio salvo.", true);
  }
  if (!cardapios.length) {
    area.innerHTML = '<p class="dica">Nenhum cardápio publicado.</p>';
    return;
  }
  area.innerHTML = cardapios.map(cardHtml).join("");

  const selBaixa = $("#baixa-cardapio");
  if (selBaixa) {
    selBaixa.innerHTML = cardapios
      .map(
        (c) =>
          `<option value="${c.id_cardapio}">${formatarData(c.data_refeicao)} · ${TIPOS[c.tipo]}</option>`,
      )
      .join("");
  }
}

function cardHtml(c) {
  const pct = Math.round((c.vagas_disponiveis / c.vagas_total) * 100);
  const itens = c.alimentos
    .map((a) => {
      const proibidoGluten = a.gluten && restricoesAluno.includes("GLUTEN");
      const proibidoLactose = a.lactose && restricoesAluno.includes("LACTOSE");
      const alerta = proibidoGluten || proibidoLactose;
      return `
      <li class="${alerta ? "item-alerta" : ""}">
        <strong>${CATEGORIAS[a.categoria]}:</strong> ${escapar(a.nome)}
        ${a.gluten ? `<span class="selo ${proibidoGluten ? "perigo" : ""}">glúten</span>` : ""}
        ${a.lactose ? `<span class="selo ${proibidoLactose ? "perigo" : ""}">lactose</span>` : ""}
        ${alerta ? " ⚠️" : ""}
      </li>`;
    })
    .join("");

  const esgotado = c.vagas_disponiveis === 0;
  return `
    <article class="cartao refeicao">
      <header>
        <h3>${TIPOS[c.tipo]}</h3>
        <span class="data">${formatarData(c.data_refeicao)}</span>
      </header>
      <ul>${itens}</ul>
      ${c.observacao ? `<p class="obs">ℹ️ ${escapar(c.observacao)}</p>` : ""}
      <div class="barra ${pct < 20 ? "baixa" : ""}"><span style="width:${pct}%"></span></div>
      <span class="vagas">${c.vagas_disponiveis} de ${c.vagas_total} vagas</span>
      <button data-reservar="${c.id_cardapio}" ${esgotado ? "disabled" : ""}>
        ${esgotado ? "Esgotado" : "Reservar"}
      </button>
    </article>`;
}

// ---------- RESERVAS E AVALIAÇÃO ----------
async function enviarAcao(acao, idCardapio) {
  if (!matricula) {
    avisar("Informe sua matrícula primeiro.", true);
    $("#matricula").focus();
    return;
  }
  try {
    const r = await api("reservas.php", {
      method: "POST",
      body: JSON.stringify({
        acao,
        matricula,
        id_cardapio: Number(idCardapio),
      }),
    });
    avisar(r.mensagem);
    await Promise.all([
      carregarCardapios(),
      carregarReservas(),
      carregarPainel(),
    ]);
  } catch (e) {
    avisar(e.message, true);
  }
}

async function enviarAvaliacao(idReserva, nota, comentario) {
  try {
    const r = await api("avaliacoes.php", {
      method: "POST",
      body: JSON.stringify({
        matricula,
        id_reserva: Number(idReserva),
        nota: Number(nota),
        comentario,
      }),
    });
    avisar(r.mensagem);
    await carregarReservas();
  } catch (e) {
    avisar(e.message, true);
  }
}

async function carregarReservas() {
  const area = $("#lista-reservas");
  if (!matricula) return;
  try {
    const reservas = await api(
      `reservas.php?matricula=${encodeURIComponent(matricula)}`,
    );
    if (!reservas.length) {
      area.innerHTML = '<p class="dica">Você ainda não tem reservas.</p>';
      return;
    }
    area.innerHTML = reservas
      .map((r) => {
        let extra = "";
        if (r.status === "RESERVADA") {
          extra = `<button class="secundario" data-cancelar="${r.id_cardapio}">Cancelar</button>`;
        } else if (r.status === "CONSUMIDA") {
          if (r.avaliacao_nota) {
            extra = `<span class="obs">⭐ Nota ${r.avaliacao_nota}/5 ${r.avaliacao_comentario ? "· " + escapar(r.avaliacao_comentario) : ""}</span>`;
          } else {
            extra = `
            <form class="form-avaliar" data-avaliar="${r.id_reserva}">
              <select name="nota" required>
                <option value="5">⭐⭐⭐⭐⭐ (5)</option>
                <option value="4">⭐⭐⭐⭐ (4)</option>
                <option value="3">⭐⭐⭐ (3)</option>
                <option value="2">⭐⭐ (2)</option>
                <option value="1">⭐ (1)</option>
              </select>
              <input name="comentario" placeholder="Comentário opcional" maxlength="150">
              <button type="submit">Avaliar</button>
            </form>`;
          }
        }
        return `
        <div class="cartao reserva" style="flex-wrap:wrap;">
          <div>
            <strong>${TIPOS[r.tipo]}</strong> · ${formatarData(r.data_refeicao)}<br>
            <span class="etiqueta ${r.status}">${r.status}</span>
          </div>
          ${extra}
        </div>`;
      })
      .join("");
  } catch (e) {
    area.innerHTML = `<p class="dica">${escapar(e.message)}</p>`;
  }
}

// ---------- PAINEL DA GESTÃO E BAIXA QR CODE ----------
async function carregarPainel() {
  try {
    const linhas = await api("painel.php");
    $("#corpo-painel").innerHTML = linhas
      .map(
        (l) => `
      <tr>
        <td>${formatarData(l.data_refeicao)}</td>
        <td>${TIPOS[l.tipo]}</td>
        <td>${l.vagas_disponiveis}/${l.vagas_total}</td>
        <td>${l.reservadas}</td><td>${l.consumidas}</td><td>${l.canceladas}</td>
      </tr>`,
      )
      .join("");
  } catch {}
}

async function processarBaixa(codigoOuMatricula) {
  const idCardapio = Number($("#baixa-cardapio").value);
  const valor = codigoOuMatricula.trim();
  const payload = /^\d{10,12}$/.test(valor)
    ? { acao: "consumir", matricula: valor, id_cardapio: idCardapio }
    : { acao: "consumir", codigo_cartao: valor, id_cardapio: idCardapio };

  try {
    const r = await api("reservas.php", {
      method: "POST",
      body: JSON.stringify(payload),
    });
    avisar(r.mensagem);
    $("#baixa-codigo").value = "";
    await Promise.all([carregarPainel(), carregarReservas()]);
  } catch (e) {
    avisar(e.message, true);
  }
}

// ---------- IDENTIFICAÇÃO ----------
async function identificar(m) {
  try {
    const aluno = await api(`aluno.php?matricula=${encodeURIComponent(m)}`);
    matricula = m;
    restricoesAluno = aluno.restricoes || [];
    localStorage.setItem("matricula", m);
    const txtRest = restricoesAluno.length
      ? ` · ⚠️ Restrição: ${restricoesAluno.join(", ")}`
      : "";
    $("#saudacao").textContent =
      `Olá, ${aluno.nome.split(" ")[0]}! ${aluno.curso} · ${aluno.cartao ?? "sem cartão"}${txtRest}`;
    await carregarCardapios();
    await carregarReservas();
  } catch (e) {
    avisar(e.message, true);
  }
}

// ---------- EVENTOS ----------
$("#form-matricula").addEventListener("submit", (ev) => {
  ev.preventDefault();
  identificar($("#matricula").value.trim());
});

$("#form-baixa")?.addEventListener("submit", (ev) => {
  ev.preventDefault();
  processarBaixa($("#baixa-codigo").value);
});

$("#btn-ler-qr")?.addEventListener("click", async () => {
  const video = $("#video-qr");
  if (!("BarcodeDetector" in window)) {
    avisar(
      "Seu navegador não suporta leitura nativa de QR; digite o código TB-XXXX ao lado.",
      true,
    );
    return;
  }
  try {
    const stream = await navigator.mediaDevices.getUserMedia({
      video: { facingMode: "environment" },
    });
    video.srcObject = stream;
    video.hidden = false;
    const detector = new BarcodeDetector({ formats: ["qr_code"] });
    const intervalo = setInterval(async () => {
      if (video.hidden) {
        clearInterval(intervalo);
        return;
      }
      const codigos = await detector.detect(video);
      if (codigos.length) {
        clearInterval(intervalo);
        stream.getTracks().forEach((t) => t.stop());
        video.hidden = true;
        $("#baixa-codigo").value = codigos[0].rawValue;
        processarBaixa(codigos[0].rawValue);
      }
    }, 600);
  } catch {
    avisar("Não foi possível acessar a câmera.", true);
  }
});

document.addEventListener("submit", (ev) => {
  if (ev.target.matches(".form-avaliar")) {
    ev.preventDefault();
    const idReserva = ev.target.dataset.avaliar;
    const nota = ev.target.nota.value;
    const comentario = ev.target.comentario.value;
    enviarAvaliacao(idReserva, nota, comentario);
  }
});
document.addEventListener("click", (ev) => {
  const alvo = ev.target;
  if (alvo.dataset.reservar) enviarAcao("reservar", alvo.dataset.reservar);
  if (alvo.dataset.cancelar && confirm("Cancelar esta reserva?"))
    enviarAcao("cancelar", alvo.dataset.cancelar);
  if (alvo.classList.contains("aba")) {
    document
      .querySelectorAll(".aba, .tela")
      .forEach((el) => el.classList.remove("ativa"));
    alvo.classList.add("ativa");
    $("#" + alvo.dataset.tela).classList.add("ativa");
  }
});
function atualizarRede() {
  const el = $("#status-rede");
  el.textContent = navigator.onLine ? "online" : "offline";
  el.className = "status " + (navigator.onLine ? "online" : "offline");
}
window.addEventListener("online", () => {
  atualizarRede();
  carregarCardapios();
});
window.addEventListener("offline", atualizarRede);
// ---------- PWA ----------
if ("serviceWorker" in navigator) {
  window.addEventListener("load", () => {
    navigator.serviceWorker
      .register("sw.js")
      .catch((err) => console.error("Falha SW:", err));
  });
}
let eventoInstalar;
window.addEventListener("beforeinstallprompt", (ev) => {
  ev.preventDefault();
  eventoInstalar = ev;
  $("#btn-instalar").hidden = false;
});
$("#btn-instalar").addEventListener("click", async () => {
  $("#btn-instalar").hidden = true;
  eventoInstalar?.prompt();
  eventoInstalar = null;
});
if (DEMO) {
  document.querySelector(".topo .marca p").textContent =
    "Campus Tobias Barreto · demonstração";
}
atualizarRede();
carregarCardapios();
carregarPainel();
if (matricula) {
  $("#matricula").value = matricula;
  identificar(matricula);
}
