'use strict';

/* ══════════════════════════════════════════════════
   CONFIG — URL base do Servlet Java
══════════════════════════════════════════════════ */
const API = {
  produto: 'produto',  // @WebServlet("/produto")
};

/* ══════════════════════════════════════════════════
   UTILITÁRIOS
══════════════════════════════════════════════════ */
const today   = () => new Date().toISOString().split('T')[0];
const esc     = s  => String(s ?? '').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
const fmt     = n  => 'R$ ' + Number(n).toFixed(2).replace('.',',').replace(/\B(?=(\d{3})+(?!\d))/g,'.');
const fmtDate = s  => { if(!s) return '—'; const[y,m,d]=s.split('-'); return `${d}/${m}/${y}`; };
const initials= name => name.trim().split(' ').map(w=>w[0]).slice(0,2).join('').toUpperCase();

const AVATAR_PALETTE = [
  {bg:'rgba(108,99,255,0.2)',color:'#a78bfa'},
  {bg:'rgba(56,189,248,0.2)',color:'#38bdf8'},
  {bg:'rgba(52,211,153,0.2)',color:'#34d399'},
  {bg:'rgba(251,191,36,0.2)',color:'#fbbf24'},
  {bg:'rgba(248,113,113,0.2)',color:'#f87171'},
  {bg:'rgba(167,139,250,0.2)',color:'#c084fc'},
];
const avatarStyle = id => {
  const p = AVATAR_PALETTE[id % AVATAR_PALETTE.length];
  return `background:${p.bg};color:${p.color}`;
};

/* ══════════════════════════════════════════════════
   API FETCH — Produtos (Java + MySQL)
   Todos os nomes de parâmetros alinhados com o DAO
══════════════════════════════════════════════════ */
async function apiGetProdutos() {
  // GET /produto?formato=json  →  doGet acao=listar
  const r = await fetch(API.produto + '?formato=json');
  if (!r.ok) throw new Error('Erro ao buscar produtos');
  return r.json();
}

async function apiSalvarProduto(data) {
  // POST /produto?formato=json  →  doPost
  // Parâmetros alinhados com ProdutoServlet.doPost + ProdutoDAO
  const params = new URLSearchParams({
    formato:            'json',
    id:                 data.id                 ?? '',
    nome:               data.nome               ?? '',
    descricao:          data.descricao          ?? '',
    preco:              data.preco              ?? '0',
    quantidadeEstoque:  data.quantidade_estoque ?? '0',   // servlet lê "quantidadeEstoque"
    categoria:          data.categoria          ?? '',
    marca:              data.fabricante         ?? '',    // app usa "fabricante", banco usa "marca"
    codigoBarras:       data.codigo_barras      ?? '',    // servlet lê "codigoBarras"
    pesoKg:             data.peso_kg            ?? '0',   // servlet lê "pesoKg"
    dataCadastro:       data.data_cadastro      ?? today(),// servlet lê "dataCadastro"
    ativo:              data.ativo === 'true' || data.ativo === true ? 'on' : '', // servlet lê "on"
  });
  const r = await fetch(API.produto, { method: 'POST', body: params });
  if (!r.ok) throw new Error('Erro ao salvar produto');
  return r.json();
}

async function apiDeletarProduto(id) {
  // GET /produto?acao=deletar&id=X&formato=json  →  doGet acao=deletar
  const r = await fetch(`${API.produto}?acao=deletar&id=${id}&formato=json`);
  if (!r.ok) throw new Error('Erro ao deletar produto');
  return r.json();
}

/* ══════════════════════════════════════════════════
   MODEL — localStorage apenas para Vendas e Funcionários
══════════════════════════════════════════════════ */
const PM = {
  VKEY: 'stockpro_v2_vendas',
  FKEY: 'stockpro_v2_funcionarios',

  getVendas()    { return JSON.parse(localStorage.getItem(this.VKEY) || '[]'); },
  saveVendas(l)  { localStorage.setItem(this.VKEY, JSON.stringify(l)); },
  insertVenda(v) { const l = this.getVendas(); v.id = Date.now(); l.push(v); this.saveVendas(l); return v; },

  getFuncs()     { return JSON.parse(localStorage.getItem(this.FKEY) || '[]'); },
  saveFuncs(l)   { localStorage.setItem(this.FKEY, JSON.stringify(l)); },
  insertFunc(f)  { const l = this.getFuncs(); f.id = Date.now(); l.push(f); this.saveFuncs(l); return f; },
  updateFunc(u)  { this.saveFuncs(this.getFuncs().map(f => f.id === u.id ? u : f)); },
  deleteFunc(id) { this.saveFuncs(this.getFuncs().filter(f => f.id !== id)); },
  funcById(id)   { return this.getFuncs().find(f => f.id === id); },
};

/* Cache local de produtos (carregado do servidor) */
let _produtos = [];

async function loadProdutos() {
  try {
    _produtos = await apiGetProdutos();
  } catch(e) {
    toast('Erro ao carregar produtos do servidor.', 'd');
    _produtos = [];
  }
}

/* ══════════════════════════════════════════════════
   NAVEGAÇÃO
══════════════════════════════════════════════════ */
function goTo(page) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
  document.getElementById('page-' + page).classList.add('active');
  document.querySelectorAll('.nav-item').forEach(n => {
    if(n.getAttribute('onclick') === `goTo('${page}')`) n.classList.add('active');
  });
  const handlers = {
    dashboard:    renderDash,
    produtos:     renderProd,
    busca:        renderBuscaInit,
    vendas:       renderVendas,
    funcionarios: renderFuncionarios
  };
  if(handlers[page]) handlers[page]();
  updateSidebar();
}

/* ══════════════════════════════════════════════════
   DASHBOARD
══════════════════════════════════════════════════ */
async function renderDash() {
  await loadProdutos();
  const prods    = _produtos;
  const vendas   = PM.getVendas();
  const todayStr = today();
  const vendasHoje  = vendas.filter(v => v.data === todayStr);
  const totalHoje   = vendasHoje.reduce((s, v) => s + v.total, 0);
  const totalEstoque= prods.reduce((s,p) => s + (Number(p.quantidade_estoque)||0), 0);

  document.getElementById('dash-stats').innerHTML = `
    <div class="stat-card" style="--c1:#6c63ff;--c2:#a78bfa">
      <div class="stat-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg></div>
      <div class="stat-label">Total de Produtos</div>
      <div class="stat-value">${prods.length}</div>
      <div class="stat-sub">${prods.filter(p=>p.ativo).length} ativos</div>
    </div>
    <div class="stat-card" style="--c1:#34d399;--c2:#059669">
      <div class="stat-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg></div>
      <div class="stat-label">Vendas Hoje</div>
      <div class="stat-value" style="color:var(--success);font-size:1.3rem">${fmt(totalHoje)}</div>
      <div class="stat-sub">${vendasHoje.length} transação(ões)</div>
    </div>
    <div class="stat-card" style="--c1:#38bdf8;--c2:#0284c7">
      <div class="stat-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg></div>
      <div class="stat-label">Itens em Estoque</div>
      <div class="stat-value" style="color:var(--info)">${totalEstoque}</div>
      <div class="stat-sub">unidades totais</div>
    </div>
    <div class="stat-card" style="--c1:#fbbf24;--c2:#d97706">
      <div class="stat-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg></div>
      <div class="stat-label">Estoque Crítico</div>
      <div class="stat-value" style="color:var(--warn)">${prods.filter(p=>(Number(p.quantidade_estoque)||0)<=5).length}</div>
      <div class="stat-sub">produtos com ≤5 unidades</div>
    </div>
    <div class="stat-card" style="--c1:#a78bfa;--c2:#7c3aed">
      <div class="stat-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
      <div class="stat-label">Funcionários</div>
      <div class="stat-value" style="color:var(--accent2)">${PM.getFuncs().filter(f=>f.ativo).length}</div>
      <div class="stat-sub">ativos cadastrados</div>
    </div>`;

  const low = prods.filter(p=>(Number(p.quantidade_estoque)||0)<=5).sort((a,b)=>a.quantidade_estoque-b.quantidade_estoque);
  document.getElementById('dash-lowstock').innerHTML = low.length
    ? low.slice(0,6).map(p=>`
      <div class="low-item">
        <div><div class="low-name">${esc(p.nome)}</div><div class="low-cat">${esc(p.categoria||'—')}</div></div>
        <span class="badge ${p.quantidade_estoque<=0?'b-inactive':'b-warn'}">${p.quantidade_estoque} un.</span>
      </div>`).join('')
    : '<div class="empty-state" style="padding:1rem"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg><p>Estoque em dia!</p></div>';

  const contagem = {};
  PM.getVendas().forEach(v => v.itens.forEach(i => {
    if(!contagem[i.nome]) contagem[i.nome] = {nome:i.nome, qty:0, total:0};
    contagem[i.nome].qty   += i.qty;
    contagem[i.nome].total += i.subtotal;
  }));
  const top = Object.values(contagem).sort((a,b)=>b.qty-a.qty).slice(0,5);
  document.getElementById('dash-top').innerHTML = top.length
    ? top.map((t,i)=>`
      <div class="top-item">
        <div class="top-rank">#${i+1}</div>
        <div class="top-info"><div class="top-name">${esc(t.nome)}</div><div class="top-qty">${t.qty} vendido(s)</div></div>
        <div class="top-val">${fmt(t.total)}</div>
      </div>`).join('')
    : '<div class="empty-state" style="padding:1rem"><p>Nenhuma venda ainda.</p></div>';

  const recentes = [...PM.getVendas()].reverse().slice(0,6);
  document.getElementById('dash-recent').innerHTML = recentes.length
    ? recentes.map(v=>{
        const f = PM.getFuncs().find(x=>x.id===v.funcionarioId) || {nome:v.funcionarioNome||'?', id:0};
        const style = avatarStyle(f.id||0);
        return `<div class="sale-item">
          <div class="sale-left">
            <div class="sale-avatar" style="${style}">${initials(f.nome||'?')}</div>
            <div>
              <div class="sale-prod">${v.itens.map(i=>i.nome).join(', ')}</div>
              <div class="sale-time">${esc(f.nome)} · ${fmtDate(v.data)} ${v.hora}</div>
            </div>
          </div>
          <div class="sale-total">${fmt(v.total)}</div>
        </div>`;
      }).join('')
    : '<div class="empty-state" style="padding:1.5rem"><p>Nenhuma venda registrada.</p></div>';

  updateSidebar();
}

/* ══════════════════════════════════════════════════
   PRODUTOS — CRUD com fetch()
══════════════════════════════════════════════════ */
let editingId = null, ativoVal = true, deleteId = null;

async function renderProd() {
  await loadProdutos();
  const search = document.getElementById('prod-search').value.toLowerCase();
  const cat    = document.getElementById('prod-filter-cat').value;
  let list = _produtos;
  if(search) list = list.filter(p =>
    (p.nome||'').toLowerCase().includes(search) ||
    (p.categoria||'').toLowerCase().includes(search) ||
    (p.marca||'').toLowerCase().includes(search)   // banco chama "marca"
  );
  if(cat) list = list.filter(p => p.categoria === cat);

  const tbody = document.getElementById('prod-tbody');
  const empty = document.getElementById('prod-empty');
  empty.style.display = list.length ? 'none' : 'block';

  tbody.innerHTML = list.map(p => `
    <tr>
      <td class="td-id">#${p.id}</td>
      <td class="td-name">${esc(p.nome)}</td>
      <td class="td-muted" title="${esc(p.descricao)}">${esc(p.descricao||'—')}</td>
      <td class="td-price">${fmt(p.preco)}</td>
      <td>${p.quantidade_estoque ?? '—'}</td>
      <td>${esc(p.categoria||'—')}</td>
      <td><span class="badge ${p.ativo?'b-active':'b-inactive'}">${p.ativo?'● Ativo':'○ Inativo'}</span></td>
      <td class="td-actions">
        <button class="btn btn-ghost btn-sm" onclick="ver(${p.id})" title="Ver detalhes">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
        </button>
        <button class="btn btn-edit btn-sm" onclick="openEdit(${p.id})" title="Editar">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
        </button>
        <button class="btn btn-danger btn-sm" onclick="confirmDelete(${p.id},'produto')" title="Excluir">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
        </button>
      </td>
    </tr>`).join('');

  // Atualizar select de categorias
  const cats = [...new Set(_produtos.map(p => p.categoria).filter(Boolean))];
  const sel  = document.getElementById('prod-filter-cat');
  const cur  = sel.value;
  sel.innerHTML = '<option value="">Todas categorias</option>' +
    cats.map(c => `<option value="${esc(c)}"${c===cur?' selected':''}>${esc(c)}</option>`).join('');
  updateSidebar();
}

function openCreate() {
  editingId = null; clearForm();
  document.getElementById('modal-title').textContent = 'Novo Produto';
  document.getElementById('f-data').value = today();
  openModal('modal-form');
}

function openEdit(id) {
  editingId = id;
  const p = _produtos.find(x => x.id === id);
  if(p) fillForm(p);
  document.getElementById('modal-title').textContent = 'Editar Produto';
  openModal('modal-form');
}

async function salvar() {
  const d = readForm();
  if(!d.nome)      { toast('Informe o nome do produto.','w'); return; }
  if(!d.categoria) { toast('Informe a categoria.','w'); return; }
  if(editingId) d.id = editingId;
  try {
    await apiSalvarProduto(d);
    toast(editingId ? 'Produto atualizado!' : 'Produto cadastrado!', 's');
    closeModal('modal-form');
    await renderProd();
  } catch(e) {
    toast('Erro ao salvar: ' + e.message, 'd');
  }
}

function ver(id) {
  const p = _produtos.find(x => x.id === id);
  if(!p) return;
  const fields = [
    ['ID', p.id, false], ['Nome', p.nome, false], ['Descrição', p.descricao||'—', true],
    ['Preço', fmt(p.preco), false], ['Qtd Estoque', p.quantidade_estoque, false],
    ['Categoria', p.categoria||'—', false], ['Cód. Barras', p.codigo_barras||'—', false],
    ['Fabricante', p.marca||'—', false],    // banco usa "marca"
    ['Peso', p.peso_kg ? p.peso_kg+'kg' : '—', false],
    ['Data Cadastro', fmtDate(p.data_cadastro), false], ['Status', p.ativo ? '● Ativo' : '○ Inativo', false],
  ];
  document.getElementById('view-content').innerHTML = fields.map(([l,v,f]) => `
    <div class="view-item${f?' full':''}">
      <div class="view-label">${l}</div>
      <div class="view-value">${esc(String(v))}</div>
    </div>`).join('');
  openModal('modal-view');
}

function confirmDelete(id, tipo = 'produto') {
  deleteId = id;
  const isFunc = tipo === 'funcionario';
  document.getElementById('confirm-title').textContent = isFunc ? 'Excluir funcionário?' : 'Excluir produto?';
  document.getElementById('confirm-msg').textContent   = 'Esta ação não pode ser desfeita.';
  document.getElementById('confirm-btn').onclick = async () => {
    if(isFunc) {
      PM.deleteFunc(id);
      closeModal('modal-confirm');
      renderFuncionarios();
      toast('Funcionário excluído.','d');
    } else {
      try {
        await apiDeletarProduto(id);
        closeModal('modal-confirm');
        toast('Produto excluído.','d');
        await renderProd();
      } catch(e) {
        toast('Erro ao excluir: ' + e.message, 'd');
      }
    }
  };
  openModal('modal-confirm');
}

function clearForm() {
  ['f-nome','f-descricao','f-preco','f-estoque','f-categoria','f-barras','f-fabricante','f-peso','f-data']
    .forEach(id => document.getElementById(id).value = '');
  ativoVal = true; updateTog();
}
function fillForm(p) {
  document.getElementById('f-nome').value       = p.nome||'';
  document.getElementById('f-descricao').value  = p.descricao||'';
  document.getElementById('f-preco').value      = p.preco||'';
  document.getElementById('f-estoque').value    = p.quantidade_estoque||'';
  document.getElementById('f-categoria').value  = p.categoria||'';
  document.getElementById('f-barras').value     = p.codigo_barras||'';
  document.getElementById('f-fabricante').value = p.marca||'';   // banco usa "marca"
  document.getElementById('f-peso').value       = p.peso_kg||'';
  document.getElementById('f-data').value       = p.data_cadastro||'';
  ativoVal = !!p.ativo; updateTog();
}
function readForm() {
  // Nomes internos do app (snake_case) — apiSalvarProduto faz o mapeamento para o servlet
  return {
    nome:               document.getElementById('f-nome').value.trim(),
    descricao:          document.getElementById('f-descricao').value.trim(),
    preco:              document.getElementById('f-preco').value||'0',
    quantidade_estoque: document.getElementById('f-estoque').value||'0',
    categoria:          document.getElementById('f-categoria').value.trim(),
    codigo_barras:      document.getElementById('f-barras').value.trim(),
    fabricante:         document.getElementById('f-fabricante').value.trim(), // será enviado como "marca"
    peso_kg:            document.getElementById('f-peso').value||'0',
    data_cadastro:      document.getElementById('f-data').value,
    ativo:              ativoVal ? 'true' : 'false',
  };
}
function toggleAtivo() { ativoVal = !ativoVal; updateTog(); }
function updateTog() {
  const t = document.getElementById('tog-ativo'), l = document.getElementById('tog-label');
  t.className = 'toggle' + (ativoVal ? ' on' : '');
  l.textContent = ativoVal ? 'Ativo' : 'Inativo';
}

/* ══════════════════════════════════════════════════
   BUSCA
══════════════════════════════════════════════════ */
async function renderBuscaInit() {
  await loadProdutos();
  const cats = [...new Set(_produtos.map(p => p.categoria).filter(Boolean))];
  const sel  = document.getElementById('b-cat');
  sel.innerHTML = '<option value="">Todas</option>' +
    cats.map(c => `<option value="${esc(c)}">${esc(c)}</option>`).join('');
  executarBusca();
}

function executarBusca() {
  const geral  = (document.getElementById('b-geral').value||'').toLowerCase().trim();
  const id     = document.getElementById('b-id').value.trim();
  const nome   = (document.getElementById('b-nome').value||'').toLowerCase().trim();
  const fab    = (document.getElementById('b-fab').value||'').toLowerCase().trim();
  const cat    = document.getElementById('b-cat').value;
  const status = document.getElementById('b-status').value;

  let list = _produtos;
  if(id)     list = list.filter(p => String(p.id).includes(id));
  if(nome)   list = list.filter(p => (p.nome||'').toLowerCase().includes(nome));
  if(fab)    list = list.filter(p => (p.marca||'').toLowerCase().includes(fab));  // banco usa "marca"
  if(geral)  list = list.filter(p =>
    (p.nome||'').toLowerCase().includes(geral) ||
    (p.marca||'').toLowerCase().includes(geral) ||
    (p.codigo_barras||'').includes(geral) ||
    (p.descricao||'').toLowerCase().includes(geral)
  );
  if(cat)    list = list.filter(p => p.categoria === cat);
  if(status === '1') list = list.filter(p => p.ativo);
  if(status === '0') list = list.filter(p => !p.ativo);

  const chips = [];
  if(geral)       chips.push(`Geral: "${geral}"`);
  if(id)          chips.push(`ID: ${id}`);
  if(nome)        chips.push(`Nome: "${nome}"`);
  if(fab)         chips.push(`Fabricante: "${fab}"`);
  if(cat)         chips.push(`Categoria: ${cat}`);
  if(status==='1') chips.push('Apenas Ativos');
  if(status==='0') chips.push('Apenas Inativos');
  document.getElementById('b-chips').innerHTML =
    chips.map(c=>`<span class="filter-chip active">${c}</span>`).join('');

  const container = document.getElementById('b-results');
  if(!list.length) {
    container.innerHTML = `<div class="empty-state"><p>Nenhum produto encontrado.</p></div>`;
    return;
  }
  container.innerHTML = `<p style="font-size:0.78rem;color:var(--muted);margin-bottom:0.75rem">${list.length} resultado(s)</p>` +
    list.map(p => `
    <div class="search-result-card">
      <div class="src-icon"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#a78bfa" stroke-width="1.8"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg></div>
      <div class="src-info">
        <div class="src-name">${esc(p.nome)}</div>
        <div class="src-meta">ID #${p.id} · ${esc(p.categoria||'—')} · ${esc(p.marca||'—')} · Cód: ${esc(p.codigo_barras||'—')}</div>
      </div>
      <div style="text-align:right;flex-shrink:0">
        <div class="src-price">${fmt(p.preco)}</div>
        <div class="src-stock">${p.quantidade_estoque} un.</div>
        <div style="margin-top:5px"><span class="badge ${p.ativo?'b-active':'b-inactive'}">${p.ativo?'Ativo':'Inativo'}</span></div>
      </div>
    </div>`).join('');
}

function limparBusca() {
  ['b-geral','b-id','b-nome','b-fab'].forEach(id => document.getElementById(id).value = '');
  document.getElementById('b-cat').value    = '';
  document.getElementById('b-status').value = '';
  document.getElementById('b-chips').innerHTML = '';
  executarBusca();
}

/* ══════════════════════════════════════════════════
   FUNCIONÁRIOS — localStorage
══════════════════════════════════════════════════ */
let editingFuncId = null, funcAtivoVal = true;

function renderFuncionarios() {
  const search = (document.getElementById('func-list-search').value||'').toLowerCase();
  let list = PM.getFuncs();
  if(search) list = list.filter(f =>
    (f.nome||'').toLowerCase().includes(search) ||
    (f.cargo||'').toLowerCase().includes(search)
  );
  const grid  = document.getElementById('func-grid');
  const empty = document.getElementById('func-empty');
  empty.style.display = list.length ? 'none' : 'block';
  grid.innerHTML = list.map(f => `
    <div class="func-card">
      <div class="func-avatar-lg" style="${avatarStyle(f.id)}">${initials(f.nome)}</div>
      <div class="func-card-info">
        <div class="func-card-name">${esc(f.nome)}</div>
        <div class="func-card-cargo">${esc(f.cargo||'—')} ${f.email?'· '+esc(f.email):''}</div>
        <div style="margin-top:6px"><span class="badge ${f.ativo?'b-active':'b-inactive'}">${f.ativo?'● Ativo':'○ Inativo'}</span></div>
      </div>
      <div class="func-card-actions">
        <button class="btn btn-edit btn-sm" onclick="openEditFunc(${f.id})">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
        </button>
        <button class="btn btn-danger btn-sm" onclick="confirmDelete(${f.id},'funcionario')">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
        </button>
      </div>
    </div>`).join('');
  updateSidebar();
}

function openCreateFunc() {
  editingFuncId = null; clearFuncForm();
  document.getElementById('modal-func-title').textContent = 'Novo Funcionário';
  openModal('modal-func-form');
}
function openEditFunc(id) {
  editingFuncId = id;
  const f = PM.funcById(id);
  document.getElementById('ff-nome').value     = f.nome||'';
  document.getElementById('ff-cargo').value    = f.cargo||'';
  document.getElementById('ff-email').value    = f.email||'';
  document.getElementById('ff-tel').value      = f.telefone||'';
  document.getElementById('ff-admissao').value = f.admissao||'';
  funcAtivoVal = !!f.ativo; updateTogFunc();
  document.getElementById('modal-func-title').textContent = 'Editar Funcionário';
  openModal('modal-func-form');
}
function salvarFunc() {
  const nome  = document.getElementById('ff-nome').value.trim();
  if(!nome)  { toast('Informe o nome.','w'); return; }
  const cargo = document.getElementById('ff-cargo').value.trim();
  if(!cargo) { toast('Informe o cargo.','w'); return; }
  const f = {
    nome, cargo,
    email:    document.getElementById('ff-email').value.trim(),
    telefone: document.getElementById('ff-tel').value.trim(),
    admissao: document.getElementById('ff-admissao').value,
    ativo:    funcAtivoVal,
  };
  if(editingFuncId) { f.id = editingFuncId; PM.updateFunc(f); toast('Funcionário atualizado!','s'); }
  else              { PM.insertFunc(f);                        toast('Funcionário cadastrado!','s'); }
  closeModal('modal-func-form'); renderFuncionarios();
}
function clearFuncForm() {
  ['ff-nome','ff-cargo','ff-email','ff-tel','ff-admissao'].forEach(id => document.getElementById(id).value = '');
  funcAtivoVal = true; updateTogFunc();
}
function toggleFunc()   { funcAtivoVal = !funcAtivoVal; updateTogFunc(); }
function updateTogFunc() {
  const t = document.getElementById('tog-func'), l = document.getElementById('tog-func-label');
  t.className   = 'toggle' + (funcAtivoVal ? ' on' : '');
  l.textContent = funcAtivoVal ? 'Ativo' : 'Inativo';
}

/* ══════════════════════════════════════════════════
   VENDAS
══════════════════════════════════════════════════ */
let funcAtual = null, carrinho = [];

function filtrarFuncionarios() {
  const q = (document.getElementById('func-search').value||'').toLowerCase().trim();
  const funcs = PM.getFuncs().filter(f => f.ativo &&
    (f.nome.toLowerCase().includes(q) || (f.cargo||'').toLowerCase().includes(q)));
  renderFuncDropdown(funcs);
}
function abrirDropdownFunc() {
  renderFuncDropdown(PM.getFuncs().filter(f => f.ativo));
}
function renderFuncDropdown(funcs) {
  const dd = document.getElementById('func-dropdown');
  dd.innerHTML = funcs.length
    ? funcs.map(f => `
      <div class="func-option" onclick="selecionarFunc(${f.id})">
        <div class="func-opt-avatar" style="${avatarStyle(f.id)}">${initials(f.nome)}</div>
        <div>
          <div class="func-opt-name">${esc(f.nome)}</div>
          <div class="func-opt-cargo">${esc(f.cargo||'—')}</div>
        </div>
      </div>`).join('')
    : '<div style="padding:0.9rem 1rem;font-size:0.84rem;color:var(--muted)">Nenhum funcionário ativo.</div>';
  dd.classList.add('open');
}
function selecionarFunc(id) {
  const f = PM.funcById(id);
  if(!f) return;
  funcAtual = f;
  document.getElementById('func-dropdown').classList.remove('open');
  document.getElementById('func-search').value = '';
  document.getElementById('func-search-section').style.display = 'none';
  document.getElementById('func-selected').style.display = 'block';
  document.getElementById('func-selected').innerHTML = `
    <div class="func-selected-badge">
      <div class="func-opt-avatar" style="${avatarStyle(f.id)};width:36px;height:36px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:0.8rem;font-weight:700;flex-shrink:0">${initials(f.nome)}</div>
      <div><div class="badge-name">${esc(f.nome)}</div><div class="badge-cargo">${esc(f.cargo||'—')}</div></div>
      <div class="func-clear" onclick="limparFuncSelecionado()">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
      </div>
    </div>`;
  toast(`Funcionário: ${f.nome}`,'s');
}
function limparFuncSelecionado() {
  funcAtual = null;
  document.getElementById('func-selected').style.display = 'none';
  document.getElementById('func-search-section').style.display = 'block';
}
document.addEventListener('click', e => {
  const wrap = document.querySelector('.func-search-wrap');
  if(wrap && !wrap.contains(e.target))
    document.getElementById('func-dropdown').classList.remove('open');
});

async function renderVendas() {
  limparFuncSelecionado();
  await loadProdutos();
  const ativos = _produtos.filter(p => p.ativo && p.quantidade_estoque > 0);
  document.getElementById('v-prod').innerHTML = ativos.length
    ? ativos.map(p=>`<option value="${p.id}">${esc(p.nome)} (${p.quantidade_estoque} un.) — ${fmt(p.preco)}</option>`).join('')
    : '<option value="">Nenhum produto ativo com estoque</option>';
  renderCarrinho();
  renderHistoricoVendas();
}

function addCarrinho() {
  if(!funcAtual) { toast('Selecione um funcionário primeiro.','w'); return; }
  const sel = document.getElementById('v-prod');
  const pid = parseInt(sel.value); if(!pid) return;
  const qty = parseInt(document.getElementById('v-qty').value)||1;
  const prod = _produtos.find(p => p.id === pid);
  if(!prod) { toast('Produto não encontrado.','d'); return; }
  if(qty > prod.quantidade_estoque) { toast(`Estoque insuficiente! Disponível: ${prod.quantidade_estoque}`,'d'); return; }
  const existing = carrinho.find(i => i.pid === pid);
  if(existing) {
    const novaQty = existing.qty + qty;
    if(novaQty > prod.quantidade_estoque) { toast('Estoque insuficiente!','d'); return; }
    existing.qty = novaQty; existing.subtotal = existing.qty * existing.preco;
  } else {
    carrinho.push({pid, nome:prod.nome, preco:prod.preco, qty, subtotal:qty*prod.preco});
  }
  document.getElementById('v-qty').value = 1;
  renderCarrinho();
  toast(`${prod.nome} adicionado!`,'s');
}
function removeCarrinho(pid) { carrinho = carrinho.filter(i => i.pid !== pid); renderCarrinho(); }
function updateQty(pid, val) {
  const qty  = parseInt(val)||1;
  const prod = _produtos.find(p => p.id === pid);
  if(qty > prod.quantidade_estoque) { toast(`Máx: ${prod.quantidade_estoque}`,'w'); renderCarrinho(); return; }
  const item = carrinho.find(i => i.pid === pid);
  if(item) { item.qty = qty; item.subtotal = qty * item.preco; }
  renderCarrinho();
}
function renderCarrinho() {
  const body  = document.getElementById('cart-body');
  const empty = document.getElementById('cart-empty');
  const total = carrinho.reduce((s,i) => s + i.subtotal, 0);
  document.getElementById('v-total').textContent = fmt(total);
  if(!carrinho.length) { body.innerHTML=''; empty.style.display='block'; return; }
  empty.style.display = 'none';
  body.innerHTML = carrinho.map(i => `
    <tr>
      <td style="font-weight:500">${esc(i.nome)}</td>
      <td>${fmt(i.preco)}</td>
      <td><input type="number" value="${i.qty}" min="1" style="width:62px;padding:0.3rem 0.4rem;font-size:0.82rem" onchange="updateQty(${i.pid},this.value)"></td>
      <td style="color:var(--success);font-weight:600">${fmt(i.subtotal)}</td>
      <td><button class="btn btn-danger btn-sm" onclick="removeCarrinho(${i.pid})">✕</button></td>
    </tr>`).join('');
}

async function finalizarVenda() {
  if(!funcAtual)      { toast('Selecione um funcionário.','w'); return; }
  if(!carrinho.length){ toast('Adicione produtos ao carrinho.','w'); return; }

  // Atualiza estoque no MySQL via servlet
  for(const item of carrinho) {
    const prod = _produtos.find(p => p.id === item.pid);
    if(prod) {
      const novaQtd = Math.max(0, prod.quantidade_estoque - item.qty);
      await apiSalvarProduto({
        id:                prod.id,
        nome:              prod.nome,
        descricao:         prod.descricao||'',
        preco:             prod.preco,
        quantidade_estoque:novaQtd,
        categoria:         prod.categoria||'',
        fabricante:        prod.marca||'',   // banco chama "marca"
        codigo_barras:     prod.codigo_barras||'',
        peso_kg:           prod.peso_kg||0,
        data_cadastro:     prod.data_cadastro,
        ativo:             prod.ativo ? 'true' : 'false',
      });
    }
  }

  const total = carrinho.reduce((s,i)=>s+i.subtotal,0);
  const now   = new Date();
  PM.insertVenda({
    funcionarioId:   funcAtual.id,
    funcionarioNome: funcAtual.nome,
    data:  today(),
    hora:  now.toLocaleTimeString('pt-BR',{hour:'2-digit',minute:'2-digit'}),
    itens: [...carrinho],
    total,
  });

  toast(`Venda de ${fmt(total)} finalizada!`, 's');
  carrinho = [];
  renderCarrinho();
  renderHistoricoVendas();
  renderDash();
  limparFuncSelecionado();
  await renderVendas();
}

function renderHistoricoVendas() {
  const todayStr  = today();
  const vendasHoje = PM.getVendas().filter(v => v.data === todayStr).reverse();
  const el = document.getElementById('v-historico');
  if(!vendasHoje.length) {
    el.innerHTML = `<div class="empty-state" style="padding:1.5rem"><p>Nenhuma venda hoje.</p></div>`;
    return;
  }
  el.innerHTML = vendasHoje.map(v => {
    const style = avatarStyle(v.funcionarioId||0);
    return `<div class="sale-item">
      <div class="sale-left">
        <div class="sale-avatar" style="${style}">${initials(v.funcionarioNome||'?')}</div>
        <div>
          <div class="sale-prod">${v.itens.map(i=>`${i.nome} ×${i.qty}`).join(' · ')}</div>
          <div class="sale-time">${esc(v.funcionarioNome)} · ${v.hora}</div>
        </div>
      </div>
      <div class="sale-total">${fmt(v.total)}</div>
    </div>`;
  }).join('');
}

/* ══════════════════════════════════════════════════
   SIDEBAR
══════════════════════════════════════════════════ */
function updateSidebar() {
  const p = _produtos.length;
  const v = PM.getVendas().length;
  const f = PM.getFuncs().length;
  document.getElementById('sb-info').innerHTML =
    `${p} produto${p!==1?'s':''} · ${v} venda${v!==1?'s':''}<br>${f} funcionário${f!==1?'s':''}`;
}

/* ══════════════════════════════════════════════════
   MODAL / TOAST
══════════════════════════════════════════════════ */
function openModal(id)  { document.getElementById(id).classList.add('open'); }
function closeModal(id) { document.getElementById(id).classList.remove('open'); }
document.querySelectorAll('.overlay').forEach(o =>
  o.addEventListener('click', e => { if(e.target === o) o.classList.remove('open'); })
);

function toast(msg, type='s') {
  const el = document.createElement('div');
  const icons = {
    s: `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#34d399" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>`,
    d: `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#f87171" stroke-width="2.5"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>`,
    w: `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#fbbf24" stroke-width="2.5"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/></svg>`,
    i: `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#38bdf8" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/></svg>`,
  };
  el.className = `toast toast-${type}`;
  el.innerHTML = icons[type] + ' ' + msg;
  document.getElementById('toasts').appendChild(el);
  setTimeout(() => el.remove(), 3200);
}

/* ══════════════════════════════════════════════════
   EVENTOS
══════════════════════════════════════════════════ */
document.getElementById('prod-search').addEventListener('input', renderProd);
document.getElementById('prod-filter-cat').addEventListener('change', renderProd);
document.getElementById('b-geral').addEventListener('keydown', e => { if(e.key==='Enter') executarBusca(); });
document.getElementById('b-id').addEventListener('keydown',   e => { if(e.key==='Enter') executarBusca(); });
document.getElementById('b-nome').addEventListener('keydown', e => { if(e.key==='Enter') executarBusca(); });
document.getElementById('b-fab').addEventListener('keydown',  e => { if(e.key==='Enter') executarBusca(); });
document.getElementById('func-list-search').addEventListener('input', renderFuncionarios);

/* ══════════════════════════════════════════════════
   SEED Funcionários (só na primeira vez)
══════════════════════════════════════════════════ */
function seedFuncionarios() {
  if(!PM.getFuncs().length) {
    [
      {nome:'Celio Santos',   cargo:'Vendedor Sênior',    email:'celio@stockpro.com',   telefone:'(11) 9 9100-0001', admissao:'2023-03-15', ativo:true},
      {nome:'Roberto Lima',   cargo:'Vendedor',           email:'roberto@stockpro.com', telefone:'(11) 9 9100-0002', admissao:'2023-07-20', ativo:true},
      {nome:'Willian Costa',  cargo:'Gerente de Vendas',  email:'willian@stockpro.com', telefone:'(11) 9 9100-0003', admissao:'2022-01-10', ativo:true},
    ].forEach(f => PM.insertFunc(f));
  }
}

/* INIT */
seedFuncionarios();
renderDash();
updateSidebar();