let equipamentos = [];
let lista = [];

document.addEventListener("DOMContentLoaded", () => {
  loadEquipamentos();
  bindEvents();
});

// ==================================
// 📦 DATABASE APARELHU TL
// ==================================
function loadEquipamentos() {
  equipamentos = [
    { nome: "AC ½ PK (500W)", watt: 500, categoria: "AC" },
    { nome: "AC ¾ PK (750W)", watt: 750, categoria: "AC" },
    { nome: "AC 1 PK (900W)", watt: 900, categoria: "AC" },
    { nome: "AC 1.5 PK (1350W)", watt: 1350, categoria: "AC" },
    { nome: "AC 2 PK (1800W)", watt: 1800, categoria: "AC" },

    { nome: "Lâmpada LED 5W", watt: 5, categoria: "LIGHTING" },
    { nome: "Lâmpada LED 9W", watt: 9, categoria: "LIGHTING" },
    { nome: "Lâmpada LED 12W", watt: 12, categoria: "LIGHTING" },
    { nome: "Downlight LED 10W", watt: 10, categoria: "LIGHTING" },

    { nome: "Frigorífiku kiik", watt: 100, categoria: "TUG" },
    { nome: "Frigorífiku boot", watt: 150, categoria: "TUG" },
    { nome: 'Televisiun 32"', watt: 60, categoria: "TUG" },
    { nome: 'Televisiun 43"', watt: 100, categoria: "TUG" },
    { nome: "Rice Cooker kiik", watt: 300, categoria: "TUG" },
    { nome: "Rice Cooker boot", watt: 500, categoria: "TUG" },
    { nome: "Mesin Fase", watt: 500, categoria: "TUG" },
    { nome: "Microwave", watt: 800, categoria: "TUG" },
    { nome: "Ventilador Teto", watt: 75, categoria: "TUG" },
    { nome: "Water Heater", watt: 3500, categoria: "TUG" },
    { nome: "Pompa Ai-han", watt: 200, categoria: "TUG" },
  ];

  renderEquipamentos(equipamentos);
}

// ==================================
// 📦 RENDER LISTA APARELHU
// ==================================
function renderEquipamentos(list) {
  const container = document.getElementById("equipList");

  container.innerHTML = list
    .map(
      (item, index) => `
      <div class="equip-item">
        <div class="equip-info">
          <h4>${item.nome}</h4>
          <small>${item.watt}W • ${item.categoria}</small>
        </div>

        <button class="btn-primary" onclick="addTabelaByName('${item.nome}')">
          ➕ TAMBAH
        </button>
      </div>
    `,
    )
    .join("");
}

// ==================================
// ➕ TAMBAH BA TABELA
// ==================================
function addTabelaByName(nome) {
  let item = equipamentos.find((e) => e.nome === nome);

  if (!item) return;

  lista.push({
    nome: item.nome,
    watt: item.watt,
    categoria: item.categoria,
  });

  renderTabela();
  kalkula();
}

// ==================================
// 📊 TABELA
// ==================================
function renderTabela() {
  const tbody = document.getElementById("tableBody");

  tbody.innerHTML = lista
    .map(
      (x, i) => `
      <tr>
        <td>${x.categoria}</td>
        <td>${x.nome}</td>
        <td>${x.watt}W</td>
        <td>1</td>
        <td>${x.watt}W</td>
        <td>${(x.watt / 220).toFixed(2)}A</td>
        <td>
          <button class="btn-remove" onclick="hapus(${i})">❌</button>
        </td>
      </tr>
    `,
    )
    .join("");
}

// ==================================
// 🗑️ HAPUS
// ==================================
function hapus(i) {
  lista.splice(i, 1);
  renderTabela();
  kalkula();
}

// ==================================
// ⚡ KALKULASAUN
// ==================================
function kalkula() {
  let total = 0;

  lista.forEach((x) => {
    total += x.watt;
  });

  let amp = total / 220;

  document.getElementById("totalWatt").innerText = total + " W";
  document.getElementById("totalKW").innerText =
    (total / 1000).toFixed(2) + " kW";
  document.getElementById("totalAmpere").innerText = amp.toFixed(2) + " A";

  // MCB
  let mcb = 6;
  if (amp > 6) mcb = 10;
  if (amp > 10) mcb = 16;
  if (amp > 16) mcb = 20;
  if (amp > 20) mcb = 32;

  document.getElementById("mcbMain").innerText = mcb + " A";

  // KABEL
  let kabel = "1.5";
  if (amp > 10) kabel = "2.5";
  if (amp > 16) kabel = "4";
  if (amp > 25) kabel = "6";

  document.getElementById("cableMain").innerText = kabel + " mm²";
}

// ==================================
// ➕ MANUAL INPUT
// ==================================
function bindEvents() {
  document.getElementById("addManualBtn").addEventListener("click", () => {
    let nama = document.getElementById("manualName").value;
    let watt = parseInt(document.getElementById("manualWatt").value);
    let grupo = document.getElementById("manualGrupo").value;

    if (nama && watt) {
      lista.push({
        nome: nama,
        watt: watt,
        categoria: grupo,
      });

      renderTabela();
      kalkula();

      document.getElementById("manualName").value = "";
      document.getElementById("manualWatt").value = "";
    }
  });
}
