<%-- 
    Document   : visualizarAluno
    Created on : 26 de nov. de 2026, 17:55:13
    Author     : chandilene
--%>
<%@page import="DAO.AlunoDAO"%>
<%@page import="model.Aluno"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detalhes do Aluno</title>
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
            AlunoDAO dao = new AlunoDAO();
            // chama o metodo
            Aluno aluno = dao.buscarPorId(id);
            //acessa o metodo do historico de matricula e coloca em uma lista
            List<Object[]> historico = dao.listarHistoricoMatricula(id);

            Turma turma = null;
            //se aluno for diferente de nulo e o seu id tambem
            if (aluno != null && aluno.getTurmaId() != null) {
                TurmaDAO turmaDAO = new TurmaDAO(); //instancia o DAO de turma
                turma = turmaDAO.buscarPorId(aluno.getTurmaId()); //acessa o metodo no DAO e preenche a variavel turma
            }
        %>
        
        <div class="container-fluid">
            <div class="row">

                <!-- Menu reutilizável -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>
        
        <!-- main -->
            <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                <div class="p-4">

                    <div class="card shadow-sm border-0">

                        <div class="card-header text-white p-4" style="background-color: #315780">

                            <h3 class="mb-1">Detalhes do Aluno</h3>

                            <small>
                                Informações completas do aluno cadastrado.
                            </small>

                        </div>

                        <div class="card-body p-4">

                            <% if (aluno != null) { %>

                                <h5 class="text-primary mb-3">
                                    <i class="bi bi-person me-2"></i>
                                    Dados pessoais
                                </h5>

                                <div class="row">

                                    <div class="col-md-6 mb-3">
                                        <strong>Nome:</strong>
                                        <p><%= aluno.getNome() %></p>
                                    </div>

                                    <div class="col-md-3 mb-3">
                                        <strong>CPF:</strong>
                                        <p><%= aluno.getCpf() %></p>
                                    </div>

                                    <div class="col-md-3 mb-3">
                                        <strong>Data de nascimento:</strong>
                                        <p>
                                            <%= aluno.getDataNascimento() != null
                                                    ? aluno.getDataNascimento() : "Não informada" %>
                                        </p>
                                    </div>

                                </div>

                            <% if (aluno != null && aluno.getResponsavel() != null
                                    && !aluno.getResponsavel().isEmpty()) { %>

                                <hr>

                                <h5 class="text-primary mb-3">
                                    <i class="bi bi-people me-2"></i>
                                    Dados do responsável
                                </h5>

                                <div class="row">

                                    <div class="col-md-6 mb-3">
                                        <strong>Nome do responsável:</strong>
                                        <p><%= aluno.getResponsavel() %></p>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <strong>Telefone do responsável:</strong>
                                        <p><%= aluno.getTelefoneResponsavel() != null && !aluno.getTelefoneResponsavel().isEmpty()
                                                ? aluno.getTelefoneResponsavel() : "Não informado" %></p>
                                    </div>

                                </div>

                            <% } %>
                            
                           
                            <hr>

                            <h5 class="text-primary mb-3">
                                <i class="bi bi-telephone me-2"></i>
                                Contato
                            </h5>

                            <div class="row">

                                <div class="col-md-4 mb-3">
                                    <strong>Telefone:</strong>
                                    <p><%= aluno.getTelefone() != null && !aluno.getTelefone().isEmpty()
                                            ? aluno.getTelefone() : "Não informado" %></p>
                                </div>

                                <div class="col-md-8 mb-3">
                                    <strong>E-mail:</strong>
                                    <p><%= aluno.getEmail() != null && !aluno.getEmail().isEmpty()
                                            ? aluno.getEmail() : "Não informado" %></p>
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
                                    <p><%= aluno.getEndereco() != null && !aluno.getEndereco().isEmpty()
                                            ? aluno.getEndereco() : "Não informado" %></p>
                                </div>

                                <div class="col-md-2 mb-3">
                                    <strong>Número:</strong>
                                    <p><%= aluno.getNumero() != null && !aluno.getNumero().isEmpty()
                                            ? aluno.getNumero() : "Não informado" %></p>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <strong>Bairro:</strong>
                                    <p><%= aluno.getBairro() != null && !aluno.getBairro().isEmpty()
                                            ? aluno.getBairro() : "Não informado" %></p>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <strong>Cidade:</strong>
                                    <p><%= aluno.getCidade() != null && !aluno.getCidade().isEmpty()
                                            ? aluno.getCidade() : "Não informada" %></p>
                                </div>

                            </div>  
                                
                            <hr>

                            <h5 class="text-primary mb-3">
                                <i class="bi bi-mortarboard me-2"></i>
                                Informações escolares
                            </h5>

                            <div class="row">

                                <div class="col-md-4 mb-3">
                                    <strong>Data da matrícula:</strong>
                                    <p><%= aluno.getDataMatricula() %></p>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <strong>Turma:</strong>
                                    <p>
                                        <%= turma != null ? turma.getNome() : "Sem turma cadastrada" %>
                                    </p>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <strong>Situação:</strong>

                                    <p>
                                        <% if ("Ativo".equals(aluno.getSituacao())) { %>

                                            <span class="badge bg-success">
                                                Ativo
                                            </span>

                                        <% } else { %>

                                            <span class="badge bg-secondary">
                                                <%= aluno.getSituacao() %>
                                            </span>

                                        <% } %>
                                    </p>
                                </div>
                            </div>
                                <hr>

                                <h5 class="text-primary mb-3">
                                    <i class="bi bi-clock-history me-2"></i>
                                    Histórico de matrículas
                                </h5>

                                <% if (historico.isEmpty()) { %>

                                    <div class="alert alert-info">
                                        <i class="bi bi-info-circle me-2"></i>
                                        Nenhum histórico de matrícula encontrado.
                                    </div>

                                <% } else { %>

                                    <div class="table-responsive">
                                        <table class="table table-hover align-middle">

                                            <thead class="table-light">
                                                <tr>
                                                    <th>Data da matrícula</th>
                                                    <th>Turma</th>
                                                    <th>Situação</th>
                                                </tr>
                                            </thead>

                                            <tbody>
                                                <!-- para cada registro montar uma linha na tabela -->
                                                <% for (Object[] registro : historico) { %>

                                                    <tr>
                                                        <td>
                                                            <%= registro[0] %>
                                                        </td>

                                                        <td>
                                                            <%= registro[1] != null
                                                                    ? registro[1] : "Sem turma" %>
                                                        </td>

                                                        <td>
                                                            <% if ("Ativo".equalsIgnoreCase((String) registro[2])) { %>
                                                                <span class="badge bg-success">Ativo</span>
                                                            <% } else { %>
                                                                <span class="badge bg-secondary">
                                                                    <%= registro[2] %>
                                                                </span>
                                                            <% } %>
                                                        </td>
                                                    </tr>

                                                <% } %>

                                            </tbody>
                                        </table>
                                    </div>

                                <% } %>   
                                    <% } else { %>

                                <div class="alert alert-warning">
                                    <i class="bi bi-exclamation-triangle me-2"></i>
                                    Aluno não encontrado.
                                </div>

                            <% } %>

                            <hr>

                            <a href="../listar/listarAlunos.jsp"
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
