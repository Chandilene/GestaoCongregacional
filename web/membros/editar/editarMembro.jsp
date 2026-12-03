<%-- 
    Document   : editarMembro
    Created on : 23 de nov. de 2026, 14:10:16
    Author     : chandilene
--%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> <%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Editar Membro</title>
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
                <!-- Menu reutilizável -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <!-- main -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <%
                            //recupera o id
                            int id = Integer.parseInt(request.getParameter("id"));
                            //instancia o DAO
                            MembroDAO dao = new MembroDAO();
                            //chama o metodo de buscar por id, e guarda na varial membro
                            Membro membro = dao.buscarPorId(id);
                        %>
                        <!-- se o membro for diferente de nulo, exibe suas informações -->
                        <% if (membro != null) { %>

                        <div class="card shadow-sm border-0">

                            <div class="card-header text-white p-3" style="background-color: #315780">

                                <h4 class="mb-0">
                                    <i class="bi bi-pencil-square me-2"></i>
                                    Editar membro
                                </h4>

                                <small>Atualize as informações cadastrais</small>

                            </div>

                            <div class="card-body p-4">

                                <form method="POST" action="atualizarMembro.jsp">

                                    <input type="hidden" name="id"
                                           value="<%= membro.getIdMembro() %>">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-person me-2"></i>
                                        Dados pessoais
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Nome</label>
                                            <input type="text" name="nome" class="form-control"
                                                   value="<%= membro.getNome() %>" required>
                                        </div>

                                        <div class="col-md-3">
                                            <label class="form-label">CPF</label>
                                            <input type="text" name="cpf" class="form-control"
                                                   value="<%= membro.getCpf() %>">
                                        </div>

                                        <div class="col-md-3">
                                            <label class="form-label">RG</label>
                                            <input type="text" name="rg" class="form-control"
                                                   value="<%= membro.getRg() %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Data de nascimento</label>
                                            <input type="date" name="dataNascimento"
                                                   class="form-control"
                                                   value="<%= membro.getDataNascimento() %>" required>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Sexo</label>
                                            <input type="text" name="sexo" class="form-control"
                                                   value="<%= membro.getSexo() %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Estado civil</label>
                                            <input type="text" name="estadoCivil" class="form-control"
                                                   value="<%= membro.getEstadoCivil() %>">
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-telephone me-2"></i>
                                        Contato
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Telefone</label>
                                            <input type="text" name="telefone" class="form-control"
                                                   value="<%= membro.getTelefone() %>">
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">E-mail</label>
                                            <input type="email" name="email" class="form-control"
                                                   value="<%= membro.getEmail() %>">
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Endereço
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Endereço</label>
                                            <input type="text" name="endereco" class="form-control"
                                                   value="<%= membro.getEndereco() %>">
                                        </div>

                                        <div class="col-md-2">
                                            <label class="form-label">Número</label>
                                            <input type="text" name="numero" class="form-control"
                                                   value="<%= membro.getNumero() %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label">Bairro</label>
                                            <input type="text" name="bairro" class="form-control"
                                                   value="<%= membro.getBairro() %>">
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">Cidade</label>
                                            <input type="text" name="cidade" class="form-control"
                                                   value="<%= membro.getCidade() %>">
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-building me-2"></i>
                                        Informações congregacionais
                                    </h5>

                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label">Data de entrada</label>
                                            <input type="date" name="dataEntrada"
                                                   class="form-control"
                                                   value="<%= membro.getDataEntrada() %>" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label">Situação</label>

                                            <select name="situacao" class="form-select">

                                                <option value="Ativo"
                                                    <%= "Ativo".equals(membro.getSituacao()) ? "selected" : "" %>>
                                                    Ativo
                                                </option>

                                                <option value="Inativo"
                                                    <%= "Inativo".equals(membro.getSituacao()) ? "selected" : "" %>>
                                                    Inativo
                                                </option>

                                            </select>
                                        </div>

                                    </div>

                                    <hr class="my-4">

                                    <div class="d-flex gap-2 justify-content-end">

                                        <a href="../listar/listarMembros.jsp"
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
                <!-- se o membro for nulo, exibe essa mensagem -->
                        <% } else { %>

                        <div class="alert alert-warning shadow-sm">

                            <i class="bi bi-exclamation-triangle me-2"></i>
                            Membro não encontrado.

                        </div>

                        <a href="../listar/listarMembros.jsp" class="btn btn-secondary">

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