<%-- 
    Document   : index
    Created on : 23 de nov. de 2026, 23:17:12
    Author     : chandilene
--%>
<%@page import="DAO.AlunoDAO"%>
<%@page import="model.Aluno"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    //recupera o id do usuario
    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
    //verifica se ja tem um usuario logado, se sim redireciona para dashboard
    if (idUsuario == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<%
    
    // Busca todos os membros cadastrados
    MembroDAO membroDAO = new MembroDAO();
    List<Membro> membros = membroDAO.listarTodos();

    // Calcula a quantidade total de membros
    int totalMembros = membros.size();

    // Conta somente os membros ativos
    int membrosAtivos = 0;

    //para cada membro em membros, se for 'ativo' conta mais 1
    for (Membro membro : membros) {
        if ("Ativo".equals(membro.getSituacao())) {
            membrosAtivos++;
        }
    }

    // Recupera o nome do usuário da sessão
    String nomeUsuario = (String) session.getAttribute("nomeUsuario");

    if (nomeUsuario == null || nomeUsuario.trim().isEmpty()) {
        nomeUsuario = "Usuário";
    }
    
    // Busca todos os alunos cadastrados
    AlunoDAO alunoDAO = new AlunoDAO();
    List<Aluno> alunos = alunoDAO.listarTodos();

    // Calcula a quantidade total de alunos
    int totalAlunos = alunos.size();


    // Busca todas as turmas cadastradas
    TurmaDAO turmaDAO = new TurmaDAO();
    List<Turma> turmas = turmaDAO.listarTodos();

    // Calcula a quantidade total de turmas
    int totalTurmas = turmas.size();
%>


<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestão Congregacional</title>
        <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <link href="styles/dashboard.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>

        <div class="container-fluid">
            <div class="row">
                <!-- Menu lateral reutilizavel vindo de menu.jspf -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %> 


                <!-- Conteudo principal da tela -->
                <main class="col-md-9 col-lg-10 p-0 d-flex flex-column min-vh-100">

                    <!-- header -->
                    <header class="topbar px-4 py-3 d-flex justify-content-between align-items-center">

                        <div>
                            <h5 class="mb-0">Dashboard</h5>
                            <small class="text-muted">Visão geral da congregação</small>
                        </div>

                        <div class="text-end">
                            <span class="text-muted small">Bem-vindo(a),</span>
                            <div class="fw-semibold">
                                <%= nomeUsuario %>
                            </div>
                        </div>

                    </header>

                    <div class="p-4 flex-grow-1">

                        <div class="mb-4">
                            <h3 class="section-title fw-bold">
                                Visão geral
                            </h3>

                            <p class="text-muted">
                                Acompanhe os principais dados da congregação.
                            </p>
                        </div>

                        <div class="row g-4">

                            <!-- total de membros -->
                            <div class="col-md-6 col-xl-3">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center">

                                            <div>
                                                <p class="text-muted mb-1">Total de membros</p>
                                                <h2 class="fw-bold mb-0">
                                                    <%= totalMembros %>
                                                </h2>
                                            </div>

                                            <div class="card-icon bg-primary-subtle">
                                                <i class="bi bi-people"></i>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6 col-xl-3">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center">

                                            <div>
                                                <p class="text-muted mb-1">Membros ativos</p>
                                                <h2 class="fw-bold mb-0">
                                                    <%= membrosAtivos %>
                                                </h2>
                                            </div>

                                            <div class="card-icon bg-success-subtle">
                                                <i class="bi bi-person-check"></i>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6 col-xl-3">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center">

                                            <div>
                                                <p class="text-muted mb-1">Total de alunos</p>
                                                <h2 class="fw-bold mb-0"><%= totalAlunos %></h2>
                                            </div>

                                            <div class="card-icon bg-warning-subtle">
                                                <i class="bi bi-mortarboard"></i>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6 col-xl-3">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center">

                                            <div>
                                                <p class="text-muted mb-1">Total de turmas</p>
                                                <h2 class="fw-bold mb-0"><%= totalTurmas %></h2>
                                            </div>

                                            <div class="card-icon bg-info-subtle">
                                                <i class="bi bi-journal-bookmark"></i>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>

                        <div class="row g-4 mt-2">

                            <div class="col-lg-7">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body p-4">

                                        <h5 class="fw-bold mb-3">
                                            Bem-vindo ao sistema!
                                        </h5>

                                        <p class="text-muted mb-3">
                                            Este sistema foi desenvolvido para facilitar
                                            a organização e o gerenciamento das informações
                                            da congregação.
                                        </p>

                                        <a href="membros/listar/listarMembros.jsp"
                                           class="btn btn-primary">
                                            Acessar membros
                                        </a>

                                    </div>
                                </div>
                            </div>

                            <div class="col-lg-5">
                                <div class="card dashboard-card shadow-sm">
                                    <div class="card-body p-4">

                                        <h5 class="fw-bold mb-3">
                                            Resumo dos membros
                                        </h5>

                                        <p class="mb-2">
                                            <span class="text-success fw-semibold">
                                                <!-- exibe o valor da variavel que guarda o numero de membros ativos -->
                                                <%= membrosAtivos %>
                                            </span>
                                            membros ativos
                                        </p>

                                        <p class="mb-0">
                                            <span class="text-secondary fw-semibold">
                                                <!-- subtrai o total de membros que nao estão ativos -->
                                                <%= totalMembros - membrosAtivos %>
                                            </span>
                                            membros inativos
                                        </p>

                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>


                </main>

            </div>
        </div>                                        

    </body>
</html>
