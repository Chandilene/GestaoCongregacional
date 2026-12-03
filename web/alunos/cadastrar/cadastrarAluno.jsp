<%-- 
    Document   : cadastrarAluno
    Created on : 26 de nov. de 2026, 17:20:39
    Author     : chandilene
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.AlunoDAO"%>
<%@page import="model.Aluno"%>
<%@page import="java.time.LocalDate"%>

<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>cadastrar aluno</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body class="bg-light">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">

                    <div class="card shadow-sm">
                        <div class="card-body text-center p-4">
                            <%
                                request.setCharacterEncoding("UTF-8");
                                // Receber os dados enviados pelo formulario

                                String nome = request.getParameter("nome");
                                String cpf = request.getParameter("cpf");
                                String dataNascimento = request.getParameter("dataNascimento");
                                String responsavel = request.getParameter("responsavel");

                                String telefone = request.getParameter("telefone");
                                String telefoneResponsavel = request.getParameter("telefoneResponsavel");
                                String email = request.getParameter("email");

                                String endereco = request.getParameter("endereco");
                                String numero = request.getParameter("numero");
                                String bairro = request.getParameter("bairro");
                                String cidade = request.getParameter("cidade");

                                String dataMatricula = request.getParameter("dataMatricula");
                                String situacao = request.getParameter("situacao");
                                String turmaId = request.getParameter("turmaId");

                                // Converter as datas recebidas do formulario
                                LocalDate nascimento = null;

                                if (dataNascimento != null && !dataNascimento.isEmpty()) {
                                    nascimento = LocalDate.parse(dataNascimento);
                                }

                                LocalDate matricula = LocalDate.parse(dataMatricula);

                                // Verificar se o aluno possui uma turma
                                Integer idTurma = null;

                                if (turmaId != null && !turmaId.isEmpty()) {
                                    idTurma = Integer.parseInt(turmaId);
                                }

                                //criar objeto aluno com os valores recebidos do form
                                Aluno aluno = new Aluno(
                                        nome,
                                        cpf,
                                        nascimento,
                                        telefone,
                                        email,
                                        endereco,
                                        numero,
                                        bairro,
                                        cidade,
                                        responsavel,
                                        telefoneResponsavel,
                                        matricula,
                                        situacao,
                                        idTurma                           
                                );

                                //criando o objeto do DAO
                                AlunoDAO alunoDAO = new AlunoDAO();
                                //chamando o metodo de cadastrar
                                boolean resultado = alunoDAO.cadastrarComTransacao(aluno);

                                if(resultado) {
                            %>
                            <div class="alert alert-success">
                                    <h4 class="alert-heading">Cadastro realizado!</h4>
                                    <p class="mb-0">
                                        O aluno foi cadastrado com sucesso.
                                    </p>
                                </div>

                                <a href="../listar/listarAlunos.jsp"
                                   class="btn btn-primary">
                                    Voltar para a listagem
                                </a>

                                <a href="formAluno.jsp"
                                   class="btn btn-outline-secondary mt-2">
                                    Cadastrar outro aluno
                                </a>

                            <% } else { %>

                                <div class="alert alert-danger">
                                    <h4 class="alert-heading">Erro no cadastro!</h4>
                                    <p class="mb-0">
                                        Não foi possível cadastrar o aluno.
                                        Verifique os dados e tente novamente.
                                    </p>
                                </div>

                                <a href="formAluno.jsp"
                                   class="btn btn-primary">
                                    Tentar novamente
                                </a>

                                <a href="../listar/listarAlunos.jsp"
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
