<%-- 
    Document   : index.jsp
    Created on : 1 de dez. de 2026, 18:03:52
    Author     : chandilene
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    //recupera o id do usuario
    Integer idUsuario = (Integer) session.getAttribute("idUsuario"); 
    //verifica se ja tem um usuario logado, se sim redireciona para dashboard
    if (idUsuario != null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    //recupera o parametro de erro se der erro
 String erro = request.getParameter("erro");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login - Gestão Congregacional</title>
        <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

        <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link rel="stylesheet"
              href="${pageContext.request.contextPath}/styles/login.css">
    </head>
    <body>

<div class="login-container">

            <div class="login-wrapper">

                <!-- Área de identificação do sistema -->
                <div class="login-brand">

                    <img src="${pageContext.request.contextPath}/assets/Logo.png"
                         alt="Logo Gestão Congregacional">

                    <p>
                        Organização, comunhão e cuidado
                        para uma gestão congregacional mais eficiente.
                    </p>

                </div>

                <!-- Área do formulário -->
                <div class="login-form-area">

                    <div class="login-form-content">

                        <div class="mb-4">

                            <h2>Bem-vindo!</h2>

                            <p class="subtitulo">
                                Acesse sua conta para continuar.
                            </p>

                        </div>

                        <!-- Mensagens de erro -->
                        <% if ("campos".equals(erro)) { %>

                            <div class="alert alert-warning alert-dismissible fade show"
                                 role="alert">

                                <i class="bi bi-exclamation-triangle me-2"></i>
                                Preencha todos os campos para continuar.

                                <button type="button" class="btn-close"
                                        data-bs-dismiss="alert"></button>

                            </div>

                        <% } else if ("login".equals(erro)) { %>

                            <div class="alert alert-danger alert-dismissible fade show"
                                 role="alert">

                                <i class="bi bi-exclamation-circle me-2"></i>
                                E-mail ou senha incorretos.
                                Verifique seus dados e tente novamente.

                                <button type="button" class="btn-close"
                                        data-bs-dismiss="alert"></button>

                            </div>

                        <% } %>

                        <!-- Formulário de login -->
                        <form action="login/validarLogin.jsp" method="POST">

                            <div class="mb-3">

                                <label for="email" class="form-label">
                                    E-mail
                                </label>

                                <div class="input-group">

                                    <span class="input-group-text bg-white">
                                        <i class="bi bi-envelope text-secondary"></i>
                                    </span>

                                    <input type="email"
                                           class="form-control"
                                           id="email"
                                           name="email"
                                           placeholder="Digite seu e-mail"
                                           required>

                                </div>

                            </div>

                            <div class="mb-4">

                                <label for="senha" class="form-label">
                                    Senha
                                </label>

                                <div class="input-group">

                                    <span class="input-group-text bg-white">
                                        <i class="bi bi-lock text-secondary"></i>
                                    </span>

                                    <input type="password"
                                           class="form-control"
                                           id="senha"
                                           name="senha"
                                           placeholder="Digite sua senha"
                                           required>

                                    <button class="btn btn-outline-secondary"
                                            type="button"
                                            id="mostrarSenha"
                                            title="Mostrar senha">

                                        <i class="bi bi-eye" id="iconeSenha"></i>

                                    </button>

                                </div>

                            </div>

                            <button type="submit" class="btn btn-login w-100">

                                <i class="bi bi-box-arrow-in-right me-2"></i>
                                Entrar

                            </button>

                        </form>

                        <div class="login-footer">

                            <i class="bi bi-shield-lock me-1"></i>
                            Acesso restrito a usuários autorizados.

                        </div>

                    </div>

                </div>

            </div>

        </div>
                    <!-- link necessario para funcionar o javascript do bootstrap -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <!-- javascript para trocar icone do olho na senha -->
        <script>

            // Recuperar os elementos da tela
            const campoSenha = document.getElementById("senha");
            const botaoMostrar = document.getElementById("mostrarSenha");
            const iconeSenha = document.getElementById("iconeSenha");

            // Alternar entre mostrar e esconder a senha
            botaoMostrar.addEventListener("click", function () {

                if (campoSenha.type === "password") {

                    campoSenha.type = "text";
                    iconeSenha.classList.remove("bi-eye");
                    iconeSenha.classList.add("bi-eye-slash");
                    botaoMostrar.title = "Esconder senha";

                } else {

                    campoSenha.type = "password";
                    iconeSenha.classList.remove("bi-eye-slash");
                    iconeSenha.classList.add("bi-eye");
                    botaoMostrar.title = "Mostrar senha";

                }

            });

        </script>
</body>
</html>
