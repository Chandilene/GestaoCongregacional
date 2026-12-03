<%-- 
    Document   : visualizarMembro
    Created on : 20 de nov. de 2026, 14:57:35
    Author     : chandilene
--%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>

        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

        <title>Detalhes do Membro</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="../../styles/dashboard.css" rel="stylesheet" type="text/css"/>

    </head>

    <body class="bg-light">

        <%
            //recupera o id
            int id = Integer.parseInt(request.getParameter("id"));
            //instancia o DAO
            MembroDAO dao = new MembroDAO();
            Membro membro = dao.buscarPorId(id);//metodo para buscar pelo id
        %>

        <div class="container-fluid">
            <div class="row">
                  <!-- Menu reutilizavel -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <!-- main -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <div class="card-header text-white p-4" style="background-color: #315780">

                                <h3 class="mb-1">Detalhes do Membro</h3>

                                <small>
                                    Informações completas do membro cadastrado.
                                </small>

                            </div>

                            <div class="card-body p-4">
                                <!-- se tiver membros, preenche os paragrafos -->
                                <% if (membro != null) { %>

                                    <!-- DADOS PESSOAIS -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-person me-2"></i>
                                        Dados pessoais
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <strong>Nome:</strong>
                                            <p><%= membro.getNome() %></p>
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <strong>CPF:</strong>
                                            <p><%= membro.getCpf() %></p>
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <strong>RG:</strong>
                                            <p><%= membro.getRg() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Data de nascimento:</strong>
                                            <p><%= membro.getDataNascimento() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Sexo:</strong>
                                            <p><%= membro.getSexo() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Estado civil:</strong>
                                            <p><%= membro.getEstadoCivil() %></p>
                                        </div>

                                    </div>

                                    <hr>

                                    <!-- CONTATO -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-telephone me-2"></i>
                                        Contato
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <strong>Telefone:</strong>
                                            <p><%= membro.getTelefone() %></p>
                                        </div>

                                        <div class="col-md-8 mb-3">
                                            <strong>E-mail:</strong>
                                            <p><%= membro.getEmail() %></p>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Endereço
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <strong>Endereço:</strong>
                                            <p><%= membro.getEndereco() %></p>
                                        </div>

                                        <div class="col-md-2 mb-3">
                                            <strong>Número:</strong>
                                            <p><%= membro.getNumero() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Bairro:</strong>
                                            <p><%= membro.getBairro() %></p>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <strong>Cidade:</strong>
                                            <p><%= membro.getCidade() %></p>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-building me-2"></i>
                                        Informações congregacionais
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <strong>Data de entrada:</strong>
                                            <p><%= membro.getDataEntrada() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Situação:</strong>

                                            <p>
                                                <% if ("Ativo".equals(membro.getSituacao())) { %>

                                                    <span class="badge bg-success">
                                                        Ativo
                                                    </span>

                                                <% } else { %>

                                                    <span class="badge bg-secondary">
                                                        <%= membro.getSituacao() %>
                                                    </span>

                                                <% } %>
                                            </p>

                                        </div>

                                    </div>

                                <% } else { %>

                                    <div class="alert alert-warning">
                                        <i class="bi bi-exclamation-triangle me-2"></i>
                                        Membro não encontrado.
                                    </div>

                                <% } %>

                                <hr>

                                <a href="listarMembros.jsp"
                                   class="btn btn-outline-secondary">

                                    <i class="bi bi-arrow-left me-1"></i>
                                    Voltar para a listagem

                                </a>

                            </div>
                        </div>

                    </div>

                </main>

            </div>
        </div>

    </body>
</html>
