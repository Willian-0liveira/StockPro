<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StockPro — Gestão de Produtos</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;1,9..40,400&display=swap" rel="stylesheet">
<link rel="stylesheet" href="style.css">
</head>
<body>
<body>

<div class="blobs"><div class="blob b1"></div><div class="blob b2"></div><div class="blob b3"></div></div>

<!-- ═══════════════════════════════════════════════
     SIDEBAR
═══════════════════════════════════════════════ -->
<nav class="sidebar">
  <div class="sidebar-logo">
    <div class="logo-mark">
      <div class="logo-icon">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
      </div>
      <span class="logo-text">StockPro</span>
    </div>
    <div class="logo-sub">Gestão de Produtos</div>
    <div class="api-badge">
      <span class="api-dot"></span>
      Pronto para Java + MySQL
    </div>
  </div>

  <div class="nav-section">
    <div class="nav-section-label">Principal</div>
    <div class="nav-item active" onclick="goTo('dashboard')">
      <span class="nav-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg></span>
      <span class="nav-label">Dashboard</span>
    </div>
    <div class="nav-item" onclick="goTo('produtos')">
      <span class="nav-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg></span>
      <span class="nav-label">Produtos</span>
    </div>
    <div class="nav-item" onclick="goTo('busca')">
      <span class="nav-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg></span>
      <span class="nav-label">Busca</span>
    </div>
    <div class="nav-item" onclick="goTo('vendas')">
      <span class="nav-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/></svg></span>
      <span class="nav-label">Vendas</span>
    </div>
  </div>

  <div class="nav-section">
    <div class="nav-section-label">Cadastros</div>
    <div class="nav-item" onclick="goTo('funcionarios')">
      <span class="nav-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></span>
      <span class="nav-label">Funcionários</span>
    </div>
  </div>

  <div class="sidebar-bottom">
    <div class="sb-info" id="sb-info">Carregando...</div>
  </div>
</nav>

<!-- ═══════════════════════════════════════════════
     MAIN
═══════════════════════════════════════════════ -->
<main class="main">

<!-- ══════ DASHBOARD ══════ -->
<div class="page active" id="page-dashboard">
  <div class="page-header">
    <div class="page-header-text"><h1>Dashboard</h1><p>Visão geral do sistema</p></div>
    <button class="btn btn-ghost" onclick="renderDash()">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="23 4 23 10 17 10"/><path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/></svg>
      Atualizar
    </button>
  </div>
  <div class="stats-grid" id="dash-stats"></div>
  <div class="dash-grid">
    <div class="card card-pad">
      <div class="section-title">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
        Estoque Baixo (≤5 un.)
      </div>
      <div id="dash-lowstock"></div>
    </div>
    <div class="card card-pad">
      <div class="section-title">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"/><polyline points="17 6 23 6 23 12"/></svg>
        Top Produtos Vendidos
      </div>
      <div id="dash-top"></div>
    </div>
  </div>
  <div style="margin-top:1rem" class="card card-pad">
    <div class="section-title">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
      Vendas Recentes
    </div>
    <div id="dash-recent"></div>
  </div>
</div>

<!-- ══════ PRODUTOS ══════ -->
<div class="page" id="page-produtos">
  <div class="page-header">
    <div class="page-header-text"><h1>Produtos</h1><p>Gerenciar catálogo de produtos — CRUD completo</p></div>
    <button class="btn btn-primary" onclick="openCreate()">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
      Novo Produto
    </button>
  </div>
  <div class="toolbar">
    <div class="search-wrap">
      <span class="si"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg></span>
      <input type="text" id="prod-search" placeholder="Buscar por nome, categoria ou fabricante...">
    </div>
    <select id="prod-filter-cat" style="background:var(--glass);border:1px solid var(--glass-b);color:var(--muted);font-size:0.84rem;padding:0.6rem 0.9rem;border-radius:var(--rs);outline:none">
      <option value="">Todas categorias</option>
    </select>
  </div>
  <div class="card tbl-wrap">
    <table>
      <thead><tr>
        <th>ID</th><th>Nome</th><th>Descrição</th><th>Preço</th>
        <th>Estoque</th><th>Categoria</th><th>Status</th><th>Ações</th>
      </tr></thead>
      <tbody id="prod-tbody"></tbody>
    </table>
    <div class="empty-state" id="prod-empty" style="display:none">
      <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
      <p>Nenhum produto encontrado.</p>
    </div>
  </div>
</div>

<!-- ══════ BUSCA ══════ -->
<div class="page" id="page-busca">
  <div class="page-header">
    <div class="page-header-text"><h1>Busca de Produtos</h1><p>Encontre produtos por qualquer campo</p></div>
  </div>
  <div class="card card-pad" style="margin-bottom:1.2rem">
    <div class="form-grid" style="margin-bottom:1rem">
      <div class="form-group">
        <label>Busca geral (nome, fabricante, código, descrição)</label>
        <input type="text" id="b-geral" placeholder="Digite qualquer termo...">
      </div>
      <div class="form-group">
        <label>Buscar por ID exato</label>
        <input type="number" id="b-id" placeholder="Ex: 1705012345678">
      </div>
      <div class="form-group">
        <label>Nome do produto</label>
        <input type="text" id="b-nome" placeholder="Ex: Notebook...">
      </div>
      <div class="form-group">
        <label>Fabricante</label>
        <input type="text" id="b-fab" placeholder="Ex: Logitech...">
      </div>
      <div class="form-group">
        <label>Categoria</label>
        <select id="b-cat"><option value="">Todas</option></select>
      </div>
      <div class="form-group">
        <label>Status</label>
        <select id="b-status">
          <option value="">Todos</option>
          <option value="1">Ativo</option>
          <option value="0">Inativo</option>
        </select>
      </div>
    </div>
    <div style="display:flex;gap:0.6rem">
      <button class="btn btn-primary" onclick="executarBusca()">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
        Buscar
      </button>
      <button class="btn btn-ghost" onclick="limparBusca()">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
        Limpar
      </button>
    </div>
  </div>
  <div style="display:flex;gap:0.5rem;flex-wrap:wrap;margin-bottom:1rem" id="b-chips"></div>
  <div id="b-results"></div>
</div>

<!-- ══════ VENDAS ══════ -->
<div class="page" id="page-vendas">
  <div class="page-header">
    <div class="page-header-text"><h1>Vendas</h1><p>Registre uma nova venda</p></div>
  </div>

  <!-- STEP 1: Funcionário -->
  <div class="venda-step">
    <div class="section-title">
      <span class="step-num">1</span>
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
      Selecionar Funcionário
    </div>
    <!-- Busca de funcionário -->
    <div id="func-search-section">
      <div class="func-search-wrap" style="position:relative">
        <span class="func-search-icon"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg></span>
        <input type="text" class="func-search-input" id="func-search" placeholder="Digite o nome do funcionário para buscar..." autocomplete="off" oninput="filtrarFuncionarios()" onfocus="abrirDropdownFunc()">
        <div class="func-dropdown" id="func-dropdown"></div>
      </div>
    </div>
    <div id="func-selected" style="display:none"></div>
  </div>

  <!-- STEP 2: Produtos -->
  <div class="venda-step">
    <div class="section-title">
      <span class="step-num">2</span>
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
      Adicionar Produtos
    </div>
    <div class="prod-add-row">
      <div class="form-group fg-prod"><label>Produto</label><select id="v-prod"></select></div>
      <div class="form-group fg-qty"><label>Quantidade</label><input type="number" id="v-qty" value="1" min="1"></div>
      <button class="btn btn-success" onclick="addCarrinho()" style="margin-bottom:1px">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
        Adicionar
      </button>
    </div>
    <table class="cart-table">
      <thead><tr><th>Produto</th><th>Preço Unit.</th><th>Qtd</th><th>Subtotal</th><th></th></tr></thead>
      <tbody id="cart-body"></tbody>
    </table>
    <div class="cart-empty" id="cart-empty">Nenhum produto adicionado ao carrinho.</div>
    <div class="venda-total">
      <div>
        <div class="venda-total-label">Total da Venda</div>
        <div class="venda-total-val" id="v-total">R$ 0,00</div>
      </div>
      <button class="btn btn-primary" onclick="finalizarVenda()" style="padding:0.8rem 1.6rem">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
        Finalizar Venda
      </button>
    </div>
  </div>

  <!-- Histórico do dia -->
  <div class="card card-pad">
    <div class="section-title">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg>
      Vendas do Dia
    </div>
    <div id="v-historico"></div>
  </div>
</div>

<!-- ══════ FUNCIONÁRIOS ══════ -->
<div class="page" id="page-funcionarios">
  <div class="page-header">
    <div class="page-header-text"><h1>Funcionários</h1><p>Gerenciar funcionários do sistema</p></div>
    <button class="btn btn-primary" onclick="openCreateFunc()">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
      Novo Funcionário
    </button>
  </div>
  <div class="toolbar">
    <div class="search-wrap">
      <span class="si"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg></span>
      <input type="text" id="func-list-search" placeholder="Buscar funcionário por nome ou cargo...">
    </div>
  </div>
  <div class="func-grid-cards" id="func-grid"></div>
  <div class="empty-state" id="func-empty" style="display:none">
    <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
    <p>Nenhum funcionário encontrado.</p>
  </div>
</div>

</main>

<!-- ═══════════════════════════════════════════════
     MODAL — PRODUTO FORM
═══════════════════════════════════════════════ -->
<div class="overlay" id="modal-form">
  <div class="modal">
    <div class="modal-header">
      <span class="modal-title">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        <span id="modal-title">Novo Produto</span>
      </span>
      <button class="modal-close" onclick="closeModal('modal-form')">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
      </button>
    </div>
    <div class="modal-body">
      <div class="form-grid">
        <div class="form-group full"><label>Nome *</label><input type="text" id="f-nome" placeholder="Ex: Notebook Gamer X500"></div>
        <div class="form-group full"><label>Descrição</label><textarea id="f-descricao" placeholder="Descreva o produto..."></textarea></div>
        <div class="form-group"><label>Preço (R$) *</label><input type="number" id="f-preco" placeholder="0.00" min="0" step="0.01"></div>
        <div class="form-group"><label>Qtd em Estoque *</label><input type="number" id="f-estoque" placeholder="0" min="0"></div>
        <div class="form-group"><label>Categoria *</label><input type="text" id="f-categoria" placeholder="Ex: Eletrônicos"></div>
        <div class="form-group"><label>Código de Barras</label><input type="text" id="f-barras" placeholder="Ex: 7891234567890"></div>
        <div class="form-group"><label>Fabricante</label><input type="text" id="f-fabricante" placeholder="Ex: Samsung"></div>
        <div class="form-group"><label>Peso (kg)</label><input type="number" id="f-peso" placeholder="0.00" min="0" step="0.01"></div>
        <div class="form-group"><label>Data de Cadastro</label><input type="date" id="f-data"></div>
        <div class="form-group"><label>Status</label>
          <div class="toggle-wrap">
            <div class="toggle on" id="tog-ativo" onclick="toggleAtivo()"></div>
            <span class="tgl-label" id="tog-label">Ativo</span>
          </div>
        </div>
      </div>
    </div>
    <div class="modal-footer">
      <button class="btn btn-ghost" onclick="closeModal('modal-form')">Cancelar</button>
      <button class="btn btn-primary" onclick="salvar()">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
        Salvar Produto
      </button>
    </div>
  </div>
</div>

<!-- ═══ MODAL VIEW PRODUTO ═══ -->
<div class="overlay" id="modal-view">
  <div class="modal">
    <div class="modal-header">
      <span class="modal-title">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
        Detalhes do Produto
      </span>
      <button class="modal-close" onclick="closeModal('modal-view')">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
      </button>
    </div>
    <div class="modal-body"><div class="view-grid" id="view-content"></div></div>
    <div class="modal-footer"><button class="btn btn-ghost" onclick="closeModal('modal-view')">Fechar</button></div>
  </div>
</div>

<!-- ═══ MODAL CONFIRM DELETE ═══ -->
<div class="overlay" id="modal-confirm">
  <div class="modal sm">
    <div class="modal-body" style="text-align:center;padding:2.2rem 1.5rem">
      <div style="width:52px;height:52px;background:rgba(248,113,113,0.12);border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 1rem">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#f87171" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
      </div>
      <h3 style="font-family:var(--font-head);margin-bottom:0.5rem" id="confirm-title">Excluir produto?</h3>
      <p style="font-size:0.84rem;color:var(--muted)" id="confirm-msg">Esta ação não pode ser desfeita.</p>
    </div>
    <div class="modal-footer" style="justify-content:center">
      <button class="btn btn-ghost" onclick="closeModal('modal-confirm')">Cancelar</button>
      <button class="btn btn-danger" id="confirm-btn">
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
        Excluir
      </button>
    </div>
  </div>
</div>

<!-- ═══ MODAL FUNCIONÁRIO FORM ═══ -->
<div class="overlay" id="modal-func-form">
  <div class="modal md">
    <div class="modal-header">
      <span class="modal-title">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
        <span id="modal-func-title">Novo Funcionário</span>
      </span>
      <button class="modal-close" onclick="closeModal('modal-func-form')">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
      </button>
    </div>
    <div class="modal-body">
      <div class="form-grid">
        <div class="form-group full"><label>Nome completo *</label><input type="text" id="ff-nome" placeholder="Ex: João da Silva"></div>
        <div class="form-group"><label>Cargo *</label><input type="text" id="ff-cargo" placeholder="Ex: Vendedor"></div>
        <div class="form-group"><label>Email</label><input type="email" id="ff-email" placeholder="joao@exemplo.com"></div>
        <div class="form-group"><label>Telefone</label><input type="tel" id="ff-tel" placeholder="(11) 9 0000-0000"></div>
        <div class="form-group"><label>Data de Admissão</label><input type="date" id="ff-admissao"></div>
        <div class="form-group"><label>Status</label>
          <div class="toggle-wrap">
            <div class="toggle on" id="tog-func" onclick="toggleFunc()"></div>
            <span class="tgl-label" id="tog-func-label">Ativo</span>
          </div>
        </div>
      </div>
    </div>
    <div class="modal-footer">
      <button class="btn btn-ghost" onclick="closeModal('modal-func-form')">Cancelar</button>
      <button class="btn btn-primary" onclick="salvarFunc()">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
        Salvar
      </button>
    </div>
  </div>
</div>

<div class="toast-box" id="toasts"></div>

<!-- ═══════════════════════════════════════════════
     JAVASCRIPT — Organizado em camadas (Model / View / Controller)
     Preparado para integração com Java Servlet + MySQL:
     Cada método do PM tem comentário de endpoint REST correspondente.
═══════════════════════════════════════════════ -->

<script src="app.js"></script>
</body>
</html>
