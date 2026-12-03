<%-- 
    Document   : cadastrarMembro
    Created on : 19 de nov. de 2026, 14:52:34
    Author     : chandilene
--%>
<%@page import="model.Membro"%>
<%@page import="DAO.MembroDAO"%>
<%@page import="java.time.LocalDate"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado do Cadastro</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
     <body class="bg-light">

        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">

                    <div class="card shadow-sm">
                        <div class="card-body text-center p-4">

                            <%
                                request.setCharacterEncoding("UTF-8");

                                //recuperando parametros
                                String nome = request.getParameter("nome");
                                String cpf = request.getParameter("cpf");
                                String rg = request.getParameter("rg");
                                String sexo = request.getParameter("sexo");
                                String telefone = request.getParameter("telefone");
                                String email = request.getParameter("email");
                                String endereco = request.getParameter("endereco");
                                String numero = request.getParameter("numero");
                                String bairro = request.getParameter("bairro");
                                String cidade = request.getParameter("cidade");
                                String estadoCivil = request.getParameter("estadoCivil");
                                String situacao = request.getParameter("situacao");

                                LocalDate dataNascimento = LocalDate.parse(
                                    request.getParameter("dataNascimento")
                                );

                                LocalDate dataEntrada = LocalDate.parse(
                                    request.getParameter("dataEntrada")
                                );

                                //montando objeto
                                Membro membro = new Membro(
                                    nome, cpf, rg, dataNascimento, sexo,
                                    telefone, email, endereco, numero,
                                    bairro, cidade, estadoCivil, dataEntrada, situacao
                                );

                                //instanciando o DAO
                                MembroDAO dao = new MembroDAO();
                                //chamando metodo de cadastrar passando o parametro
                                boolean resultado = dao.cadastrar(membro);

                                //se existir um resultado, exibe o card de sucesso ou erro na tela
                                if (resultado) {
                            %>

                                <div class="alert alert-success">
                                    <h4 class="alert-heading">Cadastro realizado!</h4>
                                    <p class="mb-0">O membro foi cadastrado com sucesso.</p>
                                </div>

                                <a href="../listar/listarMembros.jsp" class="btn btn-primary">
                                    Voltar para a listagem
                                </a>

                                <a href="formMembros.jsp.html" class="btn btn-outline-secondary mt-2">
                                    Cadastrar outro membro
                                </a>

                            <% } else { %>

                                <div class="alert alert-danger">
                                    <h4 class="alert-heading">Erro no cadastro!</h4>
                                    <p class="mb-0">Não foi possível cadastrar o membro. Verifique os dados e tente novamente.</p>
                                </div>

                                <a href="formMembros.jsp.html" class="btn btn-primary">
                                    Tentar novamente
                                </a>

                                <a href="../listar/listarMembros.jsp" class="btn btn-outline-secondary mt-2">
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
