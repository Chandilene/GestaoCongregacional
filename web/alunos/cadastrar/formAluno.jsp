<%-- 
    Document   : formAluno
    Created on : 26 de nov. de 2026, 15:29:18
    Author     : chandilene
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page import="java.util.List"%>

<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cadastrar</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
            rel="stylesheet">

        <link rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="../../styles/dashboard.css" rel="stylesheet" type="text/css"/>
    </head>
       <body class="bg-light">
           <% 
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

                                <h3 class="mb-1">Cadastro de Aluno</h3>

                                <small>
                                    Preencha os dados para cadastrar um novo aluno na EBD.
                                </small>

                            </div>

                            <div class="card-body p-4">

                                <form action="cadastrarAluno.jsp" method="POST">

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-person me-2"></i>
                                        Dados pessoais
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="nome">Nome completo:</label>
                                            <input class="form-control" type="text" name="nome" id="nome" required>
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <label class="form-label" for="cpf">CPF:</label>
                                            <input class="form-control" type="text" name="cpf" id="cpf">
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="dataNascimento">Data de nascimento:</label>
                                            <input class="form-control" type="date" name="dataNascimento" id="dataNascimento" required>
                                        </div>

                                        <div class="col-md-3 mb-3">
                                            <label class="form-label" for="responsavel">Responsável:</label>
                                            <input class="form-control" type="text" name="responsavel" id="responsavel">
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
                                            <input class="form-control" type="text" name="telefone" id="telefone">
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="telefone">Telefone Responsável:</label>
                                            <input class="form-control" type="text" name="telefoneResponsavel" id="telefoneResponsavel">
                                        </div>

                                        <div class="col-md-8 mb-3">
                                            <label class="form-label" for="email">E-mail:</label>
                                            <input class="form-control" type="email" name="email" id="email">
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
                                            <input class="form-control" type="text" name="endereco" id="endereco">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="numero">Número:</label>
                                            <input class="form-control" type="text" name="numero" id="numero">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="bairro">Bairro:</label>
                                            <input class="form-control" type="text" name="bairro" id="bairro">
                                        </div>

                                        <div class="col-md-8 mb-3">
                                            <label class="form-label" for="cidade">Cidade:</label>
                                            <input class="form-control" type="text" name="cidade" id="cidade">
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
                                            <input class="form-control" type="date" name="dataMatricula" id="dataMatricula" required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="situacao">Situação:</label>
                                            <select class="form-select" name="situacao" id="situacao">
                                                <option value="Ativo">Ativo</option>
                                                <option value="Inativo">Inativo</option>
                                            </select>
                                        </div>
                                        
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="turmaId">Turma:</label>
                                            <select class="form-select" name="turmaId" id="turmaId">
                                                <option value="">Sem turma</option>
                                                
                                                <% for (Turma turma : turmas){%>
                                                <option value="<%= turma.getIdTurma() %>">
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
                                            <i class="bi bi-person-plus me-1"></i>
                                            Cadastrar Aluno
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

