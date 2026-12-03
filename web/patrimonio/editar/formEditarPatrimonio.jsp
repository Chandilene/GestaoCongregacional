<%-- 
    Document   : formEditarPatrimonio
    Created on : 1 de dez. de 2026, 17:33:52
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
        <title>Editar Patrimônio</title>
        <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link rel="stylesheet" href="../../styles/dashboard.css">
    </head>
    <body class="bg-light">

        <div class="container-fluid">
            <div class="row">

                <!-- menu reutilizavel -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <%
                            int id = Integer.parseInt(request.getParameter("id"));//recupera id

                            PatrimonioDAO dao = new PatrimonioDAO();//instancia DAO
                            Patrimonio patrimonio = dao.buscarPorId(id);//chama metodo
                        %>

                        <% if (patrimonio != null) { //se existir patrimonio , exibe informações%>

                        <div class="card shadow-sm border-0">

                            <div class="card-header text-white p-3" style="background-color: #315780">

                                <h4 class="mb-0">
                                    <i class="bi bi-pencil-square me-2"></i>
                                    Editar patrimônio
                                </h4>

                                <small>Atualize as informações do patrimônio</small>

                            </div>

                            <div class="card-body p-4">

                                <form method="POST" action="atualizarPatrimonio.jsp">

                                    <input type="hidden" name="id"
                                           value="<%= patrimonio.getIdPatrimonio() %>">

                                    <!-- IDENTIFICAÇÃO -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-box-seam me-2"></i>
                                        Identificação do patrimônio
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Nome</label>
                                            <input type="text" name="nome" class="form-control"
                                                   value="<%= patrimonio.getNome() %>" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">Categoria</label>

                                            <select name="categoria" class="form-select" required>

                                                <option value="Móveis"
                                                    <%= "Móveis".equals(patrimonio.getCategoria()) ? "selected" : "" %>>
                                                    Móveis
                                                </option>

                                                <option value="Eletrônicos"
                                                    <%= "Eletrônicos".equals(patrimonio.getCategoria()) ? "selected" : "" %>>
                                                    Eletrônicos
                                                </option>

                                                <option value="Instrumentos musicais"
                                                    <%= "Instrumentos musicais".equals(patrimonio.getCategoria()) ? "selected" : "" %>>
                                                    Instrumentos musicais
                                                </option>

                                                <option value="Equipamentos"
                                                    <%= "Equipamentos".equals(patrimonio.getCategoria()) ? "selected" : "" %>>
                                                    Equipamentos
                                                </option>

                                                <option value="Outros"
                                                    <%= "Outros".equals(patrimonio.getCategoria()) ? "selected" : "" %>>
                                                    Outros
                                                </option>

                                            </select>
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">Descrição</label>
                                            <textarea name="descricao" class="form-control" rows="2"><%= patrimonio.getDescricao() != null ? patrimonio.getDescricao() : "" %></textarea>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Marca</label>
                                            <input type="text" name="marca" class="form-control"
                                                   value="<%= patrimonio.getMarca() != null ? patrimonio.getMarca() : "" %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Modelo</label>
                                            <input type="text" name="modelo" class="form-control"
                                                   value="<%= patrimonio.getModelo() != null ? patrimonio.getModelo() : "" %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Número de série</label>
                                            <input type="text" name="numeroSerie" class="form-control"
                                                   value="<%= patrimonio.getNumeroSerie() != null ? patrimonio.getNumeroSerie() : "" %>">
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <!-- AQUISIÇÃO -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-cart-check me-2"></i>
                                        Informações de aquisição
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-3">
                                            <label class="form-label">Quantidade</label>
                                            <input type="number" name="quantidade" class="form-control"
                                                   min="1" value="<%= patrimonio.getQuantidade() %>" required>
                                        </div>

                                        <div class="col-md-3">
                                            <label class="form-label">Valor unitário (R$)</label>
                                            <input type="number" name="valorUnitario" class="form-control"
                                                   step="0.01" min="0"
                                                   value="<%= patrimonio.getValorUnitario() != null ? patrimonio.getValorUnitario() : "" %>">
                                        </div>

                                        <div class="col-md-3">
                                            <label class="form-label">Data de aquisição</label>
                                            <input type="date" name="dataAquisicao" class="form-control"
                                                   value="<%= patrimonio.getDataAquisicao() != null ? patrimonio.getDataAquisicao() : "" %>">
                                        </div>

                                        <div class="col-md-3">
                                            <label class="form-label">Fornecedor</label>
                                            <input type="text" name="fornecedor" class="form-control"
                                                   value="<%= patrimonio.getFornecedor() != null ? patrimonio.getFornecedor() : "" %>">
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <!-- LOCALIZAÇÃO E CONSERVAÇÃO -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Localização e conservação
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Estado de conservação</label>

                                            <select name="estadoConservacao" class="form-select" required>

                                                <option value="Novo"
                                                    <%= "Novo".equals(patrimonio.getEstadoConservacao()) ? "selected" : "" %>>
                                                    Novo
                                                </option>

                                                <option value="Bom"
                                                    <%= "Bom".equals(patrimonio.getEstadoConservacao()) ? "selected" : "" %>>
                                                    Bom
                                                </option>

                                                <option value="Regular"
                                                    <%= "Regular".equals(patrimonio.getEstadoConservacao()) ? "selected" : "" %>>
                                                    Regular
                                                </option>

                                                <option value="Ruim"
                                                    <%= "Ruim".equals(patrimonio.getEstadoConservacao()) ? "selected" : "" %>>
                                                    Ruim
                                                </option>

                                            </select>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">Localização</label>
                                            <input type="text" name="localizacao" class="form-control"
                                                   value="<%= patrimonio.getLocalizacao() != null ? patrimonio.getLocalizacao() : "" %>">
                                        </div>

                                        <div class="col-md-12">
                                            <label class="form-label">Observações</label>
                                            <textarea name="observacoes" class="form-control" rows="3"><%= patrimonio.getObservacoes() != null ? patrimonio.getObservacoes() : "" %></textarea>
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <!-- BOTÕES -->
                                    <div class="d-flex gap-2 justify-content-end">

                                        <a href="../listar/listarPatrimonios.jsp"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-x-circle me-1"></i>
                                            Cancelar
                                        </a>

                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-check-circle me-1"></i>
                                            Salvar alterações
                                        </button>

                                    </div>

                                </form>

                            </div>
                        </div>

                        <% } else { //se nao existir, exibi essa mensagem%>

                        <div class="alert alert-warning shadow-sm">
                            <i class="bi bi-exclamation-triangle me-2"></i>
                            Patrimônio não encontrado.
                        </div>

                        <a href="../listar/listarPatrimonios.jsp" class="btn btn-secondary">
                            <i class="bi bi-arrow-left me-1"></i>
                            Voltar
                        </a>

                        <% } %>

                    </div>

                </main>

            </div>
        </div>

    </body>
</html>
