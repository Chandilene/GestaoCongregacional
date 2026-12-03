<%-- 
    Document   : editarAluno
    Created on : 26 de nov. de 2026, 19:41:16
    Author     : chandilene
--%>
<%@page import="java.time.LocalDate"%>
<%@page import="model.Aluno"%>
<%@page import="DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> <%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Aluno</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body>
        <%
            request.setCharacterEncoding("UTF-8");

            // Recebe os dados do formulário
            int id = Integer.parseInt(request.getParameter("id"));

            //verifica se a data de nascimento é nula
            String dataNascimento = request.getParameter("dataNascimento");
            LocalDate nascimento = null;

            if (dataNascimento != null && !dataNascimento.isEmpty()) {
                nascimento = LocalDate.parse(dataNascimento);
            }

            LocalDate matricula = LocalDate.parse(request.getParameter("dataMatricula"));

            //verifica se a turma veio nula
            String turma = request.getParameter("turmaId");
            Integer turmaId = null;

            if (turma != null && !turma.isEmpty()) {
                turmaId = Integer.parseInt(turma);
            }

            // Cria o objeto Aluno com os dados recebidos
            Aluno aluno = new Aluno(
                id,
                request.getParameter("nome"),
                request.getParameter("cpf"),
                nascimento,
                request.getParameter("telefone"),
                request.getParameter("email"),
                request.getParameter("endereco"),
                request.getParameter("numero"),
                request.getParameter("bairro"),
                request.getParameter("cidade"),
                request.getParameter("responsavel"),
                request.getParameter("telefoneResponsavel"),
                matricula,
                request.getParameter("situacao"),
                turmaId
            );
            
            // Instancia o DAO de alunos
            AlunoDAO dao = new AlunoDAO();

            // Processa a alteração
            boolean resultado = dao.editar(aluno);
        %>
        
    <div class="container py-5">

        <div class="card shadow-sm border-0 mx-auto" style="max-width: 650px;">

            <div class="card-body p-4 text-center">

                <% if (resultado) { %>

                    <div class="alert alert-success">
                        <h4 class="alert-heading">Aluno atualizado!</h4>
                        Os dados foram alterados com sucesso.
                    </div>

                <% } else { %>

                    <div class="alert alert-danger">
                        <h4 class="alert-heading">Erro na atualização!</h4>
                        Não foi possível atualizar os dados do aluno.
                    </div>

                <% } %>

                <p><strong>Identificador:</strong> <%= aluno.getIdAluno() %></p>
                <p><strong>Nome:</strong> <%= aluno.getNome() %></p>
                <p><strong>Telefone:</strong> <%= aluno.getTelefone() %></p>
                <p><strong>Situação:</strong> <%= aluno.getSituacao() %></p>

                <a href="../listar/listarAlunos.jsp" class="btn btn-primary mt-3">
                    Voltar para alunos
                </a>

            </div>
        </div>

    </div>
    </body>
</html>
