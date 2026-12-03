<%-- 
    Document   : cadastrarPatrimonio
    Created on : 1 de dez. de 2026, 16:24:11
    Author     : mellissa
--%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="model.Patrimonio"%>
<%@page import="DAO.PatrimonioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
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
                                //recupera valores
                                String nome = request.getParameter("nome");
                                String categoria = request.getParameter("categoria");
                                String descricao = request.getParameter("descricao");
                                String marca = request.getParameter("marca");
                                String modelo = request.getParameter("modelo");
                                String numeroSerie = request.getParameter("numeroSerie");

                                int quantidade = Integer.parseInt(
                                    request.getParameter("quantidade")
                                );

                                String valorTexto = request.getParameter("valorUnitario");

                                BigDecimal valorUnitario = valorTexto != null && !valorTexto.isEmpty()
                                    ? new BigDecimal(valorTexto) : BigDecimal.ZERO;

                                String dataTexto = request.getParameter("dataAquisicao");

                                LocalDate dataAquisicao = dataTexto != null && !dataTexto.isEmpty()
                                    ? LocalDate.parse(dataTexto) : null;

                                String fornecedor = request.getParameter("fornecedor");
                                String estadoConservacao = request.getParameter("estadoConservacao");
                                String localizacao = request.getParameter("localizacao");
                                String observacoes = request.getParameter("observacoes");

                                //monta objeto com dados recuperados
                                Patrimonio patrimonio = new Patrimonio(
                                    nome, categoria, descricao, marca, modelo,
                                    numeroSerie, quantidade, valorUnitario,
                                    dataAquisicao, fornecedor, estadoConservacao,
                                    localizacao, observacoes
                                );
                                //instancia o objeto
                                PatrimonioDAO dao = new PatrimonioDAO();

                                boolean resultado = dao.cadastrar(patrimonio); //chama metodo para cadastrar

                                if (resultado) { //se tiver resultado exibe
                            %>

                                <div class="alert alert-success">
                                    <h4 class="alert-heading">Cadastro realizado!</h4>
                                    <p class="mb-0">O patrimônio foi cadastrado com sucesso.</p>
                                </div>

                                <a href="../listar/listarPatrimonios.jsp" class="btn btn-primary">
                                    Voltar para a listagem
                                </a>

                                <a href="formPatrimonio.jsp" class="btn btn-outline-secondary mt-2">
                                    Cadastrar outro patrimônio
                                </a>

                            <!-- se nao exibe mensagem de erro -->
                            <% } else { %> 

                                <div class="alert alert-danger">
                                    <h4 class="alert-heading">Erro no cadastro!</h4>
                                    <p class="mb-0">Não foi possível cadastrar o patrimônio. Verifique os dados e tente novamente.</p>
                                </div>

                                <a href="formPatrimonio.jsp" class="btn btn-primary">
                                    Tentar novamente
                                </a>

                                <a href="../listar/listarPatrimonios.jsp" class="btn btn-outline-secondary mt-2">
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
