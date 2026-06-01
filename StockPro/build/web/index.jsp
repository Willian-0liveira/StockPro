<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <link rel="stylesheet" href="css/style.css">

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <link rel="shortcut icon"
              href="image/favicon.png"
              type="image/png">

        <title>CRUD Produtos</title>
    </head>

    <body>
        <script src="https://cdn.jsdelivr.net/npm/sienna-accessibility/dist/sienna-accessibility.umd.js" async></script>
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

        <main>

            <form action="controleProduto"
                  method="get"
                  class="formulario_pesquisa" >

                <section class="linha">

                    <section class="campo pequeno">


                        <input type="number"
                               name="input_id"
                               placeholder="Digite um ID para fazer uma pesquisa de produtos" class="barra_pesquisa">

                    </section>

                </section>

                <section class="container_pesquisa">

                    <input type="submit"
                           name="op"
                           value="CONSULTAR ID" class="botoes_pesquisa"
                           onclick="
               if (!document.querySelector('[name=input_id]').value.trim()) {
                   alert('Por favor, digite um ID para consultar.');
                   return false;
               }
                           ">






                    <input type="submit"
                           name="op"
                           value="CONSULTAR TODOS" class="botoes_pesquisa">

                </section>

            </form>

            <section class="resultado">

                <%
                    Produto p = (Produto) request.getAttribute("p");

                    if (p != null && p.getDescricao() != null) {
                %>
                <section class="titulo_pagina">
                    <i class="fa-solid fa-square-poll-horizontal"></i>
                    <h1>Resultado da Pesquisa</h1>
                </section>


                <section class="card_resultado">

                    <p><strong>ID:</strong> <%=p.getId()%></p>

                    <p><strong>Nome:</strong> <%=p.getNome()%></p>

                    <p><strong>Descrição:</strong> <%=p.getDescricao()%></p>

                    <p><strong>Preço:</strong>
                        R$ <%=String.format("%.2f", p.getPreco())%>
                    </p>

                    <p><strong>Quantidade:</strong>
                        <%=p.getQtd_estoque()%>
                    </p>

                    <p><strong>Categoria:</strong>
                        <%=p.getCategoria()%>
                    </p>

                    <p><strong>Peso:</strong>
                        <%=p.getPeso()%> kg
                    </p>

                    <p><strong>Status:</strong>
                        <%=p.getStatus()%>
                    </p>

                </section>

                <%
                } else if (request.getParameter("op") != null
                        && request.getParameter("op").equals("CONSULTAR ID"))  {
                %>

                <p class="mensagemErro">
                    Produto não encontrado
                </p>

                <%
                    }
                %>

            </section>


            <section class="resultadoTabela">

                <%
                    List<Produto> lprod
                            = (List<Produto>) request.getAttribute("lprod");

                    String base = request.getContextPath();

                    if (lprod != null && !lprod.isEmpty()) {
                %>

                <section class="table-container">
                    <section class="titulo_pagina">
                        <i class="fa-solid fa-clipboard-list"></i>
                        <h1>Lista de Produtos</h1>
                    </section>

                    <table>

                        <tr>
                            <th>ID</th>
                            <th>Nome</th>
                            <th>Descrição</th>
                            <th>Preço</th>
                            <th>Estoque</th>
                            <th>Categoria</th>
                            <th>Peso</th>
                            <th>Imagem</th>
                            <th>Status</th>
                            <th>Excluir</th>
                            <th>Editar</th>
                        </tr>

                        <%
                            for (Produto prod : lprod) {

                                String imgUrl = prod.getImagem_url();

                                if (imgUrl == null || imgUrl.trim().isEmpty()) {
                                    imgUrl = "image/placeholder.png";
                                }
                        %>

                        <tr>

                            <td><%=prod.getId()%></td>

                            <td><%=prod.getNome()%></td>

                            <td><%=prod.getDescricao()%></td>

                            <td>
                                R$ <%=String.format("%.2f", prod.getPreco())%>
                            </td>

                            <td><%=prod.getQtd_estoque()%></td>

                            <td><%=prod.getCategoria()%></td>

                            <td><%=prod.getPeso()%> kg</td>

                            <td align="center">

                                <img
                                    src="<%=base%>/<%=imgUrl%>"
                                    width="70"
                                    height="70"
                                    alt="<%=prod.getNome()%>"

                                    onerror="
                                    this.onerror=null;
                                    this.src='<%=base%>/image/placeholder.png';
                                    "
                                    />

                            </td>

                            <td><%=prod.getStatus()%></td>
                            <td align="center">
                                <a href="controleProduto?op=DELETAR&input_id=<%=prod.getId()%>" 
                                   onclick="return confirm('Tem certeza que deseja deletar o produto: <%=prod.getNome()%>?');">
                                    <i class="fa-solid fa-trash"></i>
                                </a>
                            </td>

                            <td align="center">
                                <a href="controleProduto?op=ATUALIZAR&input_id=<%=prod.getId()%>&origem=editar">
                                    <i class="fa-solid fa-pen-to-square"></i>
                                </a>
                            </td>

                        </tr>

                        <%
                            }
                        %>

                    </table>

                </section>

                <%
                } else if (request.getParameter("op") != null
                        && request.getParameter("op").equals("CONSULTAR TODOS")) {
                %>

                <p class="mensagemErro">
                    Nenhum produto encontrado
                </p>

                <%
                    }
                %>

            </section>


        </main>

    </body>
</html>