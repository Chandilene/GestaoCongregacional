<%-- 
    Document   : formTurma
    Created on : 28 de nov. de 2026, 22:04:09
    Author     : mellissa
--%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastrar um turma da EBD</title>
         <link rel="icon" type="image/svg+xml"
              href="${pageContext.request.contextPath}/assets/favicon.svg"/>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        
        <link href="${pageContext.request.contextPath}/styles/dashboard.css"
              rel="stylesheet" type="text/css"/>
    </head>
    <body class="bg-light">

        <%
            MembroDAO membroDAO = new MembroDAO();//instancia DAO
            List<Membro> membros = membroDAO.listarTodos();//chama metodo
        %>

        <div class="container-fluid">
            <div class="row">

                <!-- Menu reutilizável -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

                <!-- Conteúdo principal -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <!-- Cabeçalho -->
                            <div class="card-header text-white p-4" style="background-color: #315780">

                                <h3 class="mb-1">Cadastro de Turma</h3>

                                <small>
                                    Preencha os dados para cadastrar uma nova turma na EBD.
                                </small>

                            </div>

                            <div class="card-body p-4">

                                <form action="cadastrarTurma.jsp" method="POST">

                                    <!-- Informações da turma -->
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-people me-2"></i>
                                        Informações da turma
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="nome">
                                                Nome da turma:
                                            </label>

                                            <input class="form-control"
                                                   type="text"
                                                   name="nome"
                                                   id="nome"
                                                   placeholder="Ex: Crianças"
                                                   required>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="faixaEtaria">
                                                Faixa etária:
                                            </label>

                                            <select class="form-select"
                                                    name="faixaEtaria"
                                                    id="faixaEtaria"
                                                    required>

                                                <option value="">Selecione a faixa etária</option>
                                                <option value="Crianças">Crianças</option>
                                                <option value="Adolescentes">Adolescentes</option>
                                                <option value="Jovens">Jovens</option>
                                                <option value="Adultos">Adultos</option>

                                            </select>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="professorId">
                                                Professor responsável:
                                            </label>

                                            <select class="form-select"
                                                    name="professorId"
                                                    id="professorId"
                                                    required>

                                                <option value="">Selecione o professor</option>

                                                <% for (Membro membro : membros) { %>
                                                    <option value="<%= membro.getIdMembro() %>">
                                                        <%= membro.getNome() %>
                                                    </option>
                                                <% } %>

                                            </select>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="diaAula">
                                                Dia da aula:
                                            </label>

                                            <select class="form-select"
                                                    name="diaAula"
                                                    id="diaAula"
                                                    required>

                                                <option value="">Selecione o dia</option>
                                                <option value="Domingo">Domingo</option>
                                                <option value="Segunda-feira">Segunda-feira</option>
                                                <option value="Terça-feira">Terça-feira</option>
                                                <option value="Quarta-feira">Quarta-feira</option>
                                                <option value="Quinta-feira">Quinta-feira</option>
                                                <option value="Sexta-feira">Sexta-feira</option>
                                                <option value="Sábado">Sábado</option>

                                            </select>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-clock me-2"></i>
                                        Horários e organização
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="horarioInicio">
                                                Horário de início:
                                            </label>

                                            <input class="form-control"
                                                   type="time"
                                                   name="horarioInicio"
                                                   id="horarioInicio"
                                                   required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="horarioFim">
                                                Horário de término:
                                            </label>

                                            <input class="form-control"
                                                   type="time"
                                                   name="horarioFim"
                                                   id="horarioFim"
                                                   required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="sala">
                                                Sala:
                                            </label>

                                            <input class="form-control"
                                                   type="text"
                                                   name="sala"
                                                   id="sala"
                                                   placeholder="Ex: Sala 01">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="capacidade">
                                                Capacidade de alunos:
                                            </label>

                                            <input class="form-control"
                                                   type="number"
                                                   name="capacidade"
                                                   id="capacidade"
                                                   min="1"
                                                   placeholder="Ex: 20">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="dataInicio">
                                                Data de início:
                                            </label>

                                            <input class="form-control"
                                                   type="date"
                                                   name="dataInicio"
                                                   id="dataInicio"
                                                   required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="ativa">
                                                Situação:
                                            </label>

                                            <select class="form-select"
                                                    name="ativa"
                                                    id="ativa"
                                                    required>

                                                <option value="true" selected>Ativa</option>
                                                <option value="false">Inativa</option>

                                            </select>
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-card-text me-2"></i>
                                        Descrição
                                    </h5>

                                    <div class="row">

                                        <div class="col-12 mb-3">
                                            <label class="form-label" for="descricao">
                                                Descrição da turma:
                                            </label>

                                            <textarea class="form-control"
                                                      name="descricao"
                                                      id="descricao"
                                                      rows="3"
                                                      placeholder="Descreva a turma..."></textarea>
                                        </div>

                                    </div>

                                    <hr>

                                    <div class="d-flex justify-content-between flex-wrap gap-2">

                                        <a href="../listar/listarTurmas.jsp"
                                           class="btn btn-outline-secondary">

                                            <i class="bi bi-arrow-left me-1"></i>
                                            Voltar

                                        </a>

                                        <button type="submit" class="btn btn-primary">

                                            <i class="bi bi-people me-1"></i>
                                            Cadastrar Turma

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
