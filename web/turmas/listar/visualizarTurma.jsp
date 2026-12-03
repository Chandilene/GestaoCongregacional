<%-- 
    Document   : visualizarTurma
    Created on : 28 de nov. de 2026, 22:50:35
    Author     : mellissa
--%>
<%@page import="DAO.AlunoDAO"%>
<%@page import="model.Aluno"%>
<%@page import="java.util.List"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Turma"%>
<%@page import="model.Membro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Visualizar Turma</title>
        <link rel="icon" type="image/svg+xml"
              href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="../../styles/dashboard.css"
              rel="stylesheet" type="text/css"/>
    </head>
    <body class="bg-light">
        <%
            // Receber o ID da turma pela URL
            int id = Integer.parseInt(request.getParameter("id"));

            // Criar os objetos DAO
            TurmaDAO turmaDAO = new TurmaDAO();
            MembroDAO membroDAO = new MembroDAO();
            AlunoDAO alunoDAO = new AlunoDAO();

            // Buscar a turma pelo ID
            Turma turma = turmaDAO.buscarPorId(id);

            // Variável para armazenar o professor
            Membro professor = null;
            
            // variavel para armazenar a lista ds alunos da turma
            List<Aluno> alunos = null;

            // Buscar o professor e a lista de alunos caso a turma exista
            if (turma != null) {
                professor = membroDAO.buscarPorId(turma.getProfessorId());
                alunos = alunoDAO.listarPorTurma(id);
            }
        %>

        <div class="container-fluid">
            <div class="row">

                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <div class="card-header text-white p-4" style="background-color: #315780">
                                <h3 class="mb-1">Detalhes da Turma</h3>
                                <small>Confira as informações da turma cadastrada.</small>
                            </div>

                            <div class="card-body p-4">

                                <% if (turma != null) { //se tiver turma exibe suas informações %>

                                <div class="row g-4">

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Nome da turma</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getNome() %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Faixa etária</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getFaixaEtaria() %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Professor</label>
                                        <p class="form-control bg-light">
                                            <%= professor != null ? professor.getNome() : "Professor não encontrado" %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Dia da aula</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getDiaAula() %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Horário de início</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getHorarioInicio() %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Horário de término</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getHorarioFim() %>
                                        </p>
                                    </div>
                                        
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Sala</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getSala() != null && !turma.getSala().isEmpty()
                                                    ? turma.getSala() : "Não informada" %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Capacidade</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getCapacidade() > 0
                                                    ? turma.getCapacidade() + " alunos" : "Não informada" %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Data de início</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getDataInicio() %>
                                        </p>
                                    </div>

                                    <div class="col-md-6">
                                        <label class="form-label fw-bold">Situação</label>
                                        <p>
                                            <% if (turma.isAtiva()) { %>
                                                <span class="badge bg-success">Ativa</span>
                                            <% } else { %>
                                                <span class="badge bg-danger">Inativa</span>
                                            <% } %>
                                        </p>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label fw-bold">Descrição</label>
                                        <p class="form-control bg-light">
                                            <%= turma.getDescricao() != null && !turma.getDescricao().isEmpty()
                                                    ? turma.getDescricao() : "Nenhuma descrição informada" %>
                                        </p>
                                    </div>

                                </div>
                                <button class="btn btn-outline-primary w-100 text-start d-flex justify-content-between align-items-center"
                                        type="button"
                                        data-bs-toggle="collapse"
                                        data-bs-target="#listaAlunos"
                                        aria-expanded="false"
                                        aria-controls="listaAlunos">

                                    <span>
                                        <i class="bi bi-people me-2"></i>
                                        Alunos matriculados
                                        <span class="badge bg-secondary ms-2">
                                            <%= alunos.size() %>
                                        </span>
                                    </span>

                                    <i class="bi bi-chevron-down"></i>

                                </button>
                                <div class="collapse mt-3" id="listaAlunos">
                                    <% if(alunos.isEmpty()) { %>
                                    <div class="alert alert-info">
                                        <i class="bi bi-info-circle me-2"></i>
                                        Nenhum aluno matriculado nesta turma.
                                    </div>
                                    <% } else { %>
                                    <div class="table-responsive">
                                        <table class="table table-hover align-middle">
                                            <thead class="table-light">
                                                <tr>
                                                    <th>Nome do aluno</th>
                                                    <th>Telefone</th>
                                                    <th>Situação</th>
                                                </tr>
                                            </thead>
                                            
                                            <tbody>
                                                <% for (Aluno aluno : alunos) { %>

                                                <tr>
                                                    <td>
                                                        <i class="bi bi-person-circle me-2 text-secondary"></i>
                                                        <%= aluno.getNome() %>
                                                    </td>

                                                    <td>
                                                        <%= aluno.getTelefone() != null && !aluno.getTelefone().isEmpty()
                                                                ? aluno.getTelefone() : "Não informado" %>
                                                    </td>

                                                    <td>
                                                        <% if ("Ativo".equalsIgnoreCase(aluno.getSituacao())) { %>
                                                            <span class="badge bg-success">Ativo</span>
                                                        <% } else { %>
                                                            <span class="badge bg-danger">
                                                                <%= aluno.getSituacao() %>
                                                            </span>
                                                        <% } %>
                                                    </td>
                                                </tr>

                                            <% } %>
                                                
                                            </tbody>
                                        </table>
                                    </div>
                                     <% } %>
                                </div>

                            <% } else { %>

                                <div class="alert alert-danger">
                                    Turma não encontrada!
                                </div>

                            <% } %>
                            
                            <div class="mt-4">
                                <a href="../listar/listarTurmas.jsp" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> Voltar
                                </a>
                            </div>

                            </div>
                        </div>

                    </div>

                </main>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
