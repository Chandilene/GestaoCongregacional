<%-- 
    Document   : editarTurma
    Created on : 1 de dez. de 2026, 14:39:41
    Author     : mellissa
--%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.LocalTime"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body class="bg-light">
        <%
            request.setCharacterEncoding("UTF-8");

            // Receber os dados enviados pelo formulário
            int idTurma = Integer.parseInt(request.getParameter("idTurma"));
            String nome = request.getParameter("nome");
            String descricao = request.getParameter("descricao");
            String faixaEtaria = request.getParameter("faixaEtaria");
            int professorId = Integer.parseInt(request.getParameter("professorId"));
            String diaAula = request.getParameter("diaAula");

            LocalTime horarioInicio = LocalTime.parse(request.getParameter("horarioInicio"));
            LocalTime horarioFim = LocalTime.parse(request.getParameter("horarioFim"));

            String sala = request.getParameter("sala");

            int capacidade = request.getParameter("capacidade").isEmpty()
                    ? 0 : Integer.parseInt(request.getParameter("capacidade"));

            LocalDate dataInicio = LocalDate.parse(request.getParameter("dataInicio"));
            boolean ativa = Boolean.parseBoolean(request.getParameter("ativa"));
            
            // Criar um objeto da classe Turma com os dados recebidos
            Turma turma = new Turma(
                idTurma,
                nome,
                descricao,
                faixaEtaria,
                professorId,
                diaAula,
                horarioInicio,
                horarioFim,
                sala,
                capacidade,
                dataInicio,
                ativa
            );

            // Criar o objeto DAO
            TurmaDAO turmaDAO = new TurmaDAO();

            // Chamar o método para editar a turma
            boolean sucesso = turmaDAO.editar(turma);
        %>
        <div class="container min-vh-100 d-flex justify-content-center align-items-center">

            <div class="card shadow border-0 p-4 text-center"
                 style="max-width: 500px; width: 100%;">

                <% if (sucesso) { %>

                    <div class="alert alert-success">
                        <h4>Turma atualizada!</h4>
                        <p class="mb-0">
                            As informações da turma foram alteradas com sucesso.
                        </p>
                    </div>

                <% } else { %>

                    <div class="alert alert-danger">
                        <h4>Erro ao atualizar!</h4>
                        <p class="mb-0">
                            Não foi possível atualizar os dados da turma.
                        </p>
                    </div>

                <% } %>

                <a href="../listar/listarTurmas.jsp" class="btn btn-primary mt-3">
                    Voltar para a listagem
                </a>

            </div>

        </div>
    </body>
</html>
