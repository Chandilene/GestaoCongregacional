<%-- 
    Document   : formEditarTurma
    Created on : 1 de dez. de 2026, 14:09:06
    Author     : mellissa
--%>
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
        <title>Editar turma da EBD</title>
        <link rel="icon" type="image/svg+xml"
              href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        
        <link href="${pageContext.request.contextPath}/styles/dashboard.css"
              rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <%
            // Receber o ID da turma pela URL
            int id = Integer.parseInt(request.getParameter("id"));

            // Criar os objetos DAO
            TurmaDAO turmaDAO = new TurmaDAO();
            MembroDAO membroDAO = new MembroDAO();

            // Buscar a turma pelo ID
            Turma turma = turmaDAO.buscarPorId(id);

            // Buscar todos os membros para preencher o campo de professor
            java.util.List<Membro> professores = membroDAO.listarTodos();
        %>
        <div class="container-fluid">
            <div class="row">

                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <div class="card-header text-white p-4" style="background-color: #315780">
                                <h3 class="mb-1">Editar Turma</h3>
                                <small>Altere as informações da turma cadastrada.</small>
                            </div>

                            <div class="card-body p-4">

                                <% if(turma != null){ %>
                                <form action="editarTurma.jsp" method="post">
                                    <!--input escondido para guardar o id da turma -->
                                    <input type="hidden" name="idTurma" value="<%= turma.getIdTurma()%>">
                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Nome da turma</label>
                                            <input type="text" name="nome" class="form-control"
                                                   value="<%= turma.getNome() %>" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Faixa etária</label>
                                            <input type="text" name="faixaEtaria" class="form-control"
                                                   value="<%= turma.getFaixaEtaria() %>" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Professor responsável</label>

                                            <select name="professorId" class="form-select" required>

                                                <option value="">Selecione o professor</option>

                                                <% for (Membro membro : professores) { %>

                                                    <option value="<%= membro.getIdMembro() %>"
                                                        <%= membro.getIdMembro() == turma.getProfessorId()
                                                                ? "selected" : "" %>>

                                                        <%= membro.getNome() %>

                                                    </option>

                                                <% } %>

                                            </select>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Dia da aula</label>

                                            <select name="diaAula" class="form-select" required>

                                                <option value="Domingo" <%= turma.getDiaAula().equals("Domingo") ? "selected" : "" %>>Domingo</option>
                                                <option value="Segunda-feira" <%= turma.getDiaAula().equals("Segunda-feira") ? "selected" : "" %>>Segunda-feira</option>
                                                <option value="Terça-feira" <%= turma.getDiaAula().equals("Terça-feira") ? "selected" : "" %>>Terça-feira</option>
                                                <option value="Quarta-feira" <%= turma.getDiaAula().equals("Quarta-feira") ? "selected" : "" %>>Quarta-feira</option>
                                                <option value="Quinta-feira" <%= turma.getDiaAula().equals("Quinta-feira") ? "selected" : "" %>>Quinta-feira</option>
                                                <option value="Sexta-feira" <%= turma.getDiaAula().equals("Sexta-feira") ? "selected" : "" %>>Sexta-feira</option>
                                                <option value="Sábado" <%= turma.getDiaAula().equals("Sábado") ? "selected" : "" %>>Sábado</option>

                                            </select>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Horário de início</label>

                                            <input type="time" name="horarioInicio" class="form-control"
                                                   value="<%= turma.getHorarioInicio() %>" required>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Horário de término</label>

                                            <input type="time" name="horarioFim" class="form-control"
                                                   value="<%= turma.getHorarioFim() %>" required>
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Sala</label>

                                            <input type="text" name="sala" class="form-control"
                                                   value="<%= turma.getSala() != null ? turma.getSala() : "" %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Capacidade de alunos</label>

                                            <input type="number" name="capacidade" class="form-control"
                                                   min="1"
                                                   value="<%= turma.getCapacidade() > 0 ? turma.getCapacidade() : "" %>">
                                        </div>

                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Data de início</label>

                                            <input type="date" name="dataInicio" class="form-control"
                                                   value="<%= turma.getDataInicio() %>" required>
                                        </div>

                                        <div class="col-md-6">
                                            <label class="form-label fw-bold">Situação da turma</label>

                                            <select name="ativa" class="form-select" required>

                                                <option value="true" <%= turma.isAtiva() ? "selected" : "" %>>
                                                    Ativa
                                                </option>

                                                <option value="false" <%= !turma.isAtiva() ? "selected" : "" %>>
                                                    Inativa
                                                </option>

                                            </select>
                                        </div>

                                        <div class="col-12">
                                            <label class="form-label fw-bold">Descrição</label>

                                            <textarea name="descricao" class="form-control" rows="4"><%= turma.getDescricao() != null ? turma.getDescricao() : "" %></textarea>
                                        </div>

                                    </div>
                                    <div class="d-flex gap-2 mt-4">

                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-check-circle"></i> Salvar alterações
                                        </button>

                                        <a href="../listar/listarTurmas.jsp" class="btn btn-secondary">
                                            <i class="bi bi-arrow-left"></i> Cancelar
                                        </a>

                                    </div>
                                </form>
                            <% } else { %>

                                <div class="alert alert-danger">
                                    Turma não encontrada!
                                </div>

                            <% } %>

                            </div>
                        </div>

                    </div>

                </main>

            </div>
        </div>
    </body>
</html>
