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

        <title>Login — StockPro</title>
    </head>

    <body class="body-login">
        <script src="https://cdn.jsdelivr.net/npm/sienna-accessibility/dist/sienna-accessibility.umd.js" async></script>


        <main class="container">


            <section class="login-card">


                         <section class="logo_area">
                <img src="image/logo.png" alt="Logo" class="logo">
            </section>


                <h1>Bem-vindo</h1>
                <h2>Faça login para acessar o sistema</h2>


                <%
                    String erro = (String) request.getAttribute("erro");
                    if (erro != null) {
                %>
                <p class="mensagemErro">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <%=erro%>
                </p>
                <%
                    }
                %>


                <form action="LoginServlet" method="post">


                    <section class="campo">
                        <label for="email">
                            <i class="fa-solid fa-envelope" aria-hidden="true"></i>
                            E-mail
                        </label>
                        <input type="email"
                               id="email"
                               name="email"
                               placeholder="seu@email.com"
                               required>
                    </section>

                    <section class="campo campo-senha">
                        <label for="senha">
                            <i class="fa-solid fa-lock" aria-hidden="true"></i>
                            Senha
                        </label>
                        <input type="password"
                               id="senha"
                               name="senha"
                               placeholder="Digite sua senha"
                               required>
                        <button type="button"
                                class="toggle-senha"
                                onclick="toggleSenha()"
                                aria-label="Mostrar ou ocultar senha">
                            <i class="fa-regular fa-eye" id="eye-icon"></i>
                        </button>
                    </section>

                    <section class="opcoes">
                        <label class="lembrar">
                            <input type="checkbox" name="lembrar">
                            Lembrar-me
                        </label>
                    </section>

                    <section class="botoes">
                        <button type="submit" class="btn-login">
                            <i class="fa-solid fa-right-to-bracket" aria-hidden="true"></i>
                            Entrar
                        </button>
                    </section>

                </form>

            </section>

        </main>

        <script>
            function toggleSenha() {
                const input = document.getElementById('senha');
                const icon = document.getElementById('eye-icon');

                if (input.type === 'password') {
                    input.type = 'text';
                    icon.className = 'fa-regular fa-eye-slash';
                } else {
                    input.type = 'password';
                    icon.className = 'fa-regular fa-eye';
                }
            }
        </script>

    </body>
</html>