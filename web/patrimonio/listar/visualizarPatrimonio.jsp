<%-- 
    Document   : visualizarPatrimonio
    Created on : 1 de dez. de 2026, 16:41:00
    Author     : mellissa
--%>
<%@page import="DAO.PatrimonioDAO"%>
<%@page import="model.Patrimonio"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detalhes do Patrimonio</title>
        <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="../../styles/dashboard.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="bg-light">

        <%
            //recupera id
            int id = Integer.parseInt(request.getParameter("id"));

            PatrimonioDAO dao = new PatrimonioDAO();//instancia DAO
            Patrimonio patrimonio = dao.buscarPorId(id); //chama metodo
        %>

        <div class="container-fluid">
            <div class="row">

                <!-- Menu reutilizavel -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <!-- main -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            
                            <div class="card-header  text-white p-4" style="background-color: #315780">

                                <h3 class="mb-1">Detalhes do Patrimônio</h3>

                                <small>
                                    Informações completas do patrimônio cadastrado.
                                </small>

                            </div>

                            <div class="card-body p-4">
                                <!-- exibe informações do patrimonio -->
                                <% if (patrimonio != null) { %>

                                  
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-box-seam me-2"></i>
                                        Identificação do patrimônio
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <strong>Nome:</strong>
                                            <p><%= patrimonio.getNome() %></p>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <strong>Categoria:</strong>
                                            <p><%= patrimonio.getCategoria() %></p>
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <strong>Descrição:</strong>
                                            <p><%= patrimonio.getDescricao() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Marca:</strong>
                                            <p><%= patrimonio.getMarca() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Modelo:</strong>
                                            <p><%= patrimonio.getModelo() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Número de série:</strong>
                                            <p><%= patrimonio.getNumeroSerie() %></p>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-cart-check me-2"></i>
                                        Informações de aquisição
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <strong>Quantidade:</strong>
                                            <p><%= patrimonio.getQuantidade() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Valor unitário:</strong>
                                            <p>R$ <%= patrimonio.getValorUnitario() %></p>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <strong>Data de aquisição:</strong>
                                            <p><%= patrimonio.getDataAquisicao() != null
                                                ? patrimonio.getDataAquisicao() : "Não informada" %></p>
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <strong>Fornecedor:</strong>
                                            <p><%= patrimonio.getFornecedor() %></p>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Localização e conservação
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <strong>Estado de conservação:</strong>

                                            <p>
                                                <% if ("Novo".equals(patrimonio.getEstadoConservacao())
                                                   || "Bom".equals(patrimonio.getEstadoConservacao())) { %>

                                                    <span class="badge bg-success">
                                                        <%= patrimonio.getEstadoConservacao() %>
                                                    </span>

                                                <% } else { %>

                                                    <span class="badge bg-secondary">
                                                        <%= patrimonio.getEstadoConservacao() %>
                                                    </span>

                                                <% } %>
                                            </p>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <strong>Localização:</strong>
                                            <p><%= patrimonio.getLocalizacao() %></p>
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <strong>Observações:</strong>
                                            <p><%= patrimonio.getObservacoes() %></p>
                                        </div>

                                    </div>

                                <% } else { %>

                                    <div class="alert alert-warning">
                                        <i class="bi bi-exclamation-triangle me-2"></i>
                                        Patrimônio não encontrado.
                                    </div>

                                <% } %>

                                <hr>

                                <a href="../listar/listarPatrimonios.jsp"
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
