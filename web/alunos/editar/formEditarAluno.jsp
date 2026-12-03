<%-- 
    Document   : formEditarAluno
    Created on : 26 de nov. de 2026, 18:52:32
    Author     : chandilene
--%>
<%@page import="java.util.List"%>
<%@page import="DAO.AlunoDAO"%>
<%@page import="model.Aluno"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> <%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Aluno</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

        <link rel="stylesheet" href="../../styles/dashboard.css">
        
    </head>
           <body class="bg-light">
           <% 
                //receber id do aluno
                int id = Integer.parseInt(request.getParameter("id"));
                
                //dados do aluno
                AlunoDAO alunoDAO = new AlunoDAO();
                Aluno aluno = alunoDAO.buscarPorId(id);
                //dados da turma do aluno
                TurmaDAO turmaDAO = new TurmaDAO();
                List<Turma> turmas = turmaDAO.listarTodos();
           %>

        <div class="container-fluid">
            <div class="row">
                 <!-- Menu reutilizavel -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <!-- main -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <!-- header -->
                            <div class="card-header text-white p-4" style="background-color: #315780">

                                <h3 class="mb-1">Editar Aluno</h3>

                                <small>
                                    Altere os dados do aluno cadastrado.
                                </small>

                            </div>

                            <div class="card-body p-4">

                                <form action="editarAluno.jsp" method="POST">
                                    <input type="hidden" name="id" value="<%= aluno.getIdAluno() %>">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-person me-2"></i>
                                        Dados pessoais
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="nome">Nome completo:</label>
                                            <input class="form-control" type="text" name="nome" id="nome" value="<%= aluno.getNome()%>" required>
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <label class="form-label" for="cpf">CPF:</label>
                                            <input class="form-control" type="text" name="cpf" id="cpf" value="<%= aluno.getCpf() != null ? aluno.getCpf() : "" %>">
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="dataNascimento">Data de nascimento:</label>
                                            <input class="form-control" type="date" name="dataNascimento" id="dataNascimento" value="<%= aluno.getDataNascimento() != null ? aluno.getDataNascimento() : "" %>">
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <label class="form-label" for="responsavel">Responsável:</label>
                                            <input class="form-control" type="text" name="responsavel" id="responsavel" value="<%= aluno.getResponsavel() != null ? aluno.getResponsavel() : "" %>">
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-telephone me-2"></i>
                                        Contato
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="telefone">Telefone:</label>
                                            <input class="form-control" type="text" name="telefone" id="telefone"
                                                value="<%= aluno.getTelefone() != null ? aluno.getTelefone() : "" %>">
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="telefone">Telefone Responsável:</label>
                                            <input class="form-control" type="text" name="telefoneResponsavel" id="telefoneResponsavel"
                                                   value="<%= aluno.getTelefoneResponsavel() != null ? aluno.getTelefoneResponsavel() : "" %>">
                                        </div>

                                        <div class="col-md-8 mb-3">
                                            <label class="form-label" for="email">E-mail:</label>
                                            <input class="form-control" type="email" name="email" id="email"
                                                   value="<%= aluno.getEmail() != null ? aluno.getEmail() : "" %>">
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Endereço
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-8 mb-3">
                                            <label class="form-label" for="endereco">Endereço:</label>
                                            <input class="form-control" type="text" name="endereco" id="endereco"
                                                   value="<%= aluno.getEndereco() != null ? aluno.getEndereco() : "" %>">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="numero">Número:</label>
                                            <input class="form-control" type="text" name="numero" id="numero"
                                                   value="<%= aluno.getNumero() != null ? aluno.getNumero() : "" %>">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="bairro">Bairro:</label>
                                            <input class="form-control" type="text" name="bairro" id="bairro"
                                                   value="<%= aluno.getBairro() != null ? aluno.getBairro() : "" %>">
                                        </div>

                                        <div class="col-md-8 mb-3">
                                            <label class="form-label" for="cidade">Cidade:</label>
                                            <input class="form-control" type="text" name="cidade" id="cidade"
                                                   value="<%= aluno.getCidade() != null ? aluno.getCidade() : "" %>">
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-building me-2"></i>
                                        Informações congregacionais
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="dataMatricula">Data da matrícula:</label>
                                            <input class="form-control" type="date" name="dataMatricula" id="dataMatricula"
                                                   value="<%= aluno.getDataMatricula() %>" required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="situacao">Situação:</label>
                                            <select class="form-select" name="situacao" id="situacao">

                                                <option value="Ativo" <%= aluno.getSituacao().equals("Ativo") ? "selected" : "" %>>
                                                    Ativo
                                                </option>

                                                <option value="Inativo" <%= aluno.getSituacao().equals("Inativo") ? "selected" : "" %>>
                                                    Inativo
                                                </option>

                                            </select>
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="turmaId">Turma:</label>
                                            <select class="form-select" name="turmaId" id="turmaId">
                                                    <option value="" <%= aluno.getTurmaId() == null ? "selected" : "" %>>
                                                        Sem turma
                                                    </option>

                                                    <% for (Turma turma : turmas) { %>

                                                        <option value="<%= turma.getIdTurma() %>"
                                                            <%= aluno.getTurmaId() != null && aluno.getTurmaId() == turma.getIdTurma() ? "selected" : "" %>>

                                                            <%= turma.getNome() %>

                                                        </option>

                                                    <% } %>
                                            </select>
                                        </div>

                                    </div>

                                    <hr>

                                    <!-- botão de voltar ou cadastrar -->
                                    <div class="d-flex justify-content-between flex-wrap gap-2">

                                        <a href="../listar/listarAlunos.jsp"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-arrow-left me-1"></i>
                                            Voltar
                                        </a>

                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-pencil-square me-1"></i>
                                            Editar Aluno
                                        </button>

                                    </div>

                                </form>

                            </div>
                        </div>

                    </div>

                </main>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
