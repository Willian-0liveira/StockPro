<%-- 
    Document   : index
    Created on : 27 de mai. de 2026, 23:54:52
    Author     : Micro
--%>

<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <link rel="shortcut icon"
              href="image/favicon.png"
              type="image/png">
        <title>Loja Virtual</title>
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
            <section class="titulo_pagina">
                <i class="fa-solid fa-box"></i>
                <h1>Controle de Produtos</h1>
            </section>
            <form action="controleProduto" method="get" class="formControleProduto">



                <section class="linha">


                    <section class="campo grande">
                        <label>
                            <i class="fa-solid fa-tag"></i>
                            Nome
                        </label>

                        <input type="text" name="input_nome" placeholder="Digite um nome de Produto">
                    </section>

                </section>

                <section class="linha">

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-align-left"></i>
                            Descrição
                        </label>

                        <input type="text" name="input_descricao" placeholder="Digite uma descricao do produto">
                    </section>

                </section>

                <section class="linha">

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-dollar-sign"></i>
                            Preço
                        </label>

                        <input type="number" name="input_preco" placeholder="Ex: 199.90">
                    </section>

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-boxes-stacked"></i>
                            Estoque
                        </label>

                        <input type="number" name="input_qtd_estoque" placeholder="Ex: 1">
                    </section>

                </section>

                <section class="linha">

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-layer-group"></i>
                            Categoria
                        </label>

                        <input type="text" name="input_categoria" placeholder="Ex: Eletricos">
                    </section>

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-weight-hanging"></i>
                            Peso
                        </label>

                        <input type="number" name="input_peso" placeholder="Ex:10">
                    </section>

                </section>

                <section class="linha">

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-image"></i>
                            URL Imagem
                        </label>

                        <input type="text" name="input_imagem_url" placeholder="Ex: imagem.png">
                    </section>

                </section>

                <section class="linha">

                    <section class="campo">
                        <label>
                            <i class="fa-solid fa-circle-check"></i>
                            Status
                        </label>

                        <input type="text" name="input_status" placeholder="Ex: Ativo/Inativo">
                    </section>

                </section>

                <section class="botoes">
                    <input type="submit" name="op" value="CADASTRAR">

                </section>

            </form>

        </main>

    </body>
</html>
