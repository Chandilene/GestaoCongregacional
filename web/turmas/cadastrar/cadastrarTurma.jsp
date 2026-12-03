<%-- 
    Document   : cadastrarTurma
    Created on : 28 de nov. de 2026, 22:31:56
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

        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">

                    <div class="card shadow-sm">
                        <div class="card-body text-center p-4">

                            <%
                                request.setCharacterEncoding("UTF-8");

                                // Receber os dados enviados pelo formulário
                                String nome = request.getParameter("nome");
                                String descricao = request.getParameter("descricao");
                                String faixaEtaria = request.getParameter("faixaEtaria");
                                int professorId = Integer.parseInt(request.getParameter("professorId"));
                                String diaAula = request.getParameter("diaAula");

                                String horarioInicioTexto = request.getParameter("horarioInicio");
                                String horarioFimTexto = request.getParameter("horarioFim");

                                String sala = request.getParameter("sala");
                                String capacidadeTexto = request.getParameter("capacidade");
                                String dataInicioTexto = request.getParameter("dataInicio");
                                String ativaTexto = request.getParameter("ativa");

                                // Converter os horários recebidos do formulário
                                LocalTime horarioInicio = LocalTime.parse(horarioInicioTexto);
                                LocalTime horarioFim = LocalTime.parse(horarioFimTexto);

                                // Converter a capacidade
                                int capacidade = 0;

                                if (capacidadeTexto != null && !capacidadeTexto.isEmpty()) {
                                    capacidade = Integer.parseInt(capacidadeTexto);
                                }

                                // Converter a data de início
                                LocalDate dataInicio = LocalDate.parse(dataInicioTexto);

                                // Converter a situação
                                boolean ativa = Boolean.parseBoolean(ativaTexto);

                                // Criar objeto Turma com os valores recebidos do formulário
                                Turma turma = new Turma(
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

                                // Criar objeto do DAO
                                TurmaDAO turmaDAO = new TurmaDAO();

                                // Chamar o método de cadastrar
                                boolean resultado = turmaDAO.cadastrar(turma);

                                if (resultado) {
                            %>

                                <div class="alert alert-success">
                                    <h4 class="alert-heading">Cadastro realizado!</h4>
                                    <p class="mb-0">
                                        A turma foi cadastrada com sucesso.
                                    </p>
                                </div>

                                <a href="../listar/listarTurmas.jsp"
                                   class="btn btn-primary">
                                    Voltar para a listagem
                                </a>

                                <a href="formTurma.jsp"
                                   class="btn btn-outline-secondary mt-2">
                                    Cadastrar outra turma
                                </a>

                            <% } else { %>

                                <div class="alert alert-danger">
                                    <h4 class="alert-heading">Erro no cadastro!</h4>
                                    <p class="mb-0">
                                        Não foi possível cadastrar a turma.
                                        Verifique os dados e tente novamente.
                                    </p>
                                </div>

                                <a href="formTurma.jsp"
                                   class="btn btn-primary">
                                    Tentar novamente
                                </a>

                                <a href="../listar/listarTurmas.jsp"
                                   class="btn btn-outline-secondary mt-2">
                                    Voltar para a listagem
                                </a>

                            <% } %>

                        </div>
                    </div>

                </div>
            </div>
        </div>

    </body>
</html>

</html>
