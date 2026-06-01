<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">

        <title>Editar Produto</title>
        <link rel="stylesheet" href="css/style.css">

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <link rel="shortcut icon"
              href="image/favicon.png"
              type="image/png">
    </head>
    <body>
        <header>

            <section class="logo_area">
                <img src="image/logo.png" alt="Logo" class="logo">
            </section>

            <nav>
                <ul>

                    <li>
                        <a href="index.jsp" class="botao_explorar">
                            <i class="fa-solid fa-compass"></i>
                            Explorar
                        </a>
                    </li>

                    <li>
                        <a href="tela_produto.jsp">
                            <i class="fa-solid fa-box"></i>
                            Produtos
                        </a>
                    </li>

                </ul>
            </nav>

        </header>
        <script src="https://cdn.jsdelivr.net/npm/sienna-accessibility/dist/sienna-accessibility.umd.js" async></script>
        <%
            Produto p = (Produto) request.getAttribute("p");
        %>
        <main>


            <form action="controleProduto" method="post" class="card_editar">
                
            <section class="titulo_pagina">
                <i class="fa-solid fa-pen-to-square"></i>
                <h1>Editar Produto</h1>
            </section>

            <span class="badge_id">
                <i class="fa-solid fa-fingerprint"></i>
                ID do Produto: <%= p.getId()%>
            </span>
                <input type="hidden" name="op" value="ATUALIZAR">
                <input type="hidden" name="input_id" value="<%= p.getId()%>">

                <section class="linha">
                    <section class="campo grande">
                        <label><i class="fa-solid fa-tag"></i> Nome</label>
                        <input type="text" name="input_nome" value="<%= p.getNome()%>" required>
                    </section>
                    <section class="campo">
                        <label><i class="fa-solid fa-layer-group"></i> Categoria</label>
                        <input type="text" name="input_categoria" value="<%= p.getCategoria()%>">
                    </section>
                </section>

                <section class="linha">
                    <section class="campo">
                        <label><i class="fa-solid fa-align-left"></i> Descrição</label>
                        <input type="text" name="input_descricao" value="<%= p.getDescricao()%>">
                    </section>
                </section>

                <section class="separador">Valores e estoque</section>

                <section class="linha">
                    <section class="campo">
                        <label><i class="fa-solid fa-circle-dollar-to-slot"></i> Preço (R$)</label>
                        <input type="number" step="0.01" name="input_preco" value="<%= p.getPreco()%>" required>
                    </section>
                    <section class="campo">
                        <label><i class="fa-solid fa-cubes"></i> Estoque</label>
                        <input type="number" name="input_qtd_estoque" value="<%= p.getQtd_estoque()%>" required>
                    </section>
                    <section class="campo pequeno">
                        <label><i class="fa-solid fa-weight-hanging"></i> Peso (kg)</label>
                        <input type="number" step="0.01" name="input_peso" value="<%= p.getPeso()%>">
                    </section>
                </section>

                <section class="separador">Mídia e status</section>

                <section class="linha">
                    <section class="campo grande">
                        <label><i class="fa-solid fa-image"></i> URL da Imagem</label>
                        <input type="text" name="input_imagem_url" value="<%= p.getImagem_url() != null ? p.getImagem_url() : ""%>">
                    </section>
                    <section class="campo pequeno">
                        <label><i class="fa-solid fa-circle-check"></i> Status</label>
                        <input type="text" name="input_status" value="<%= p.getStatus()%>">
                    </section>
                </section>

                <section class="botoes_editar">
                    <button type="submit" class="btn_salvar" onclick="return confirm('Deseja atualizar: <%= p.getNome()%>?');">
                        <i class="fa-solid fa-floppy-disk"></i> 
                    </button>
                    <a href="index.jsp" class="btn_cancelar">
                        <i class="fa-solid fa-rotate-left"></i> 
                    </a>
                    <a href="controleProduto?op=DELETAR&input_id=<%= p.getId()%>"
                       class="btn_deletar"
                       onclick="return confirm('Deseja deletar: <%= p.getNome()%>?');">
                        <i class="fa-solid fa-trash"></i> 
                    </a>
                </section>

            </form>
        </main>
</html>