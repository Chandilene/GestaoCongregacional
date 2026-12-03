<%-- 
    Document   : atualizarPatrimonio
    Created on : 1 de dez. de 2026, 17:37:01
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

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body>

        <%
            request.setCharacterEncoding("UTF-8");

            // Recebe os dados do formulário
            String valorTexto = request.getParameter("valorUnitario");
            BigDecimal valorUnitario = valorTexto != null && !valorTexto.isEmpty()
                    ? new BigDecimal(valorTexto) : BigDecimal.ZERO;

            String dataTexto = request.getParameter("dataAquisicao");
            LocalDate dataAquisicao = dataTexto != null && !dataTexto.isEmpty()
                    ? LocalDate.parse(dataTexto) : null;

            Patrimonio patrimonio = new Patrimonio(
                Integer.parseInt(request.getParameter("id")),
                request.getParameter("nome"),
                request.getParameter("categoria"),
                request.getParameter("descricao"),
                request.getParameter("marca"),
                request.getParameter("modelo"),
                request.getParameter("numeroSerie"),
                Integer.parseInt(request.getParameter("quantidade")),
                valorUnitario,
                dataAquisicao,
                request.getParameter("fornecedor"),
                request.getParameter("estadoConservacao"),
                request.getParameter("localizacao"),
                request.getParameter("observacoes")
            );

            // Instancia o DAO de patrimônio
            PatrimonioDAO dao = new PatrimonioDAO();

            // Processa a alteração
            boolean resultado = dao.editar(patrimonio);
        %>

        <div class="container py-5">

            <div class="card shadow-sm border-0 mx-auto" style="max-width: 650px;">

                <div class="card-body p-4 text-center">

                    <% if (resultado) { %>

                        <div class="alert alert-success">
                            <h4 class="alert-heading">Patrimônio atualizado!</h4>
                            Os dados foram alterados com sucesso.
                        </div>

                    <% } else { %>

                        <div class="alert alert-danger">
                            <h4 class="alert-heading">Erro na atualização!</h4>
                            Não foi possível atualizar os dados do patrimônio.
                        </div>

                    <% } %>

                    <p><strong>Identificador:</strong> <%= patrimonio.getIdPatrimonio() %></p>
                    <p><strong>Nome:</strong> <%= patrimonio.getNome() %></p>
                    <p><strong>Categoria:</strong> <%= patrimonio.getCategoria() %></p>
                    <p><strong>Quantidade:</strong> <%= patrimonio.getQuantidade() %></p>

                    <a href="../listar/listarPatrimonios.jsp" class="btn btn-primary mt-3">
                        Voltar para patrimônios
                    </a>

                </div>
            </div>

        </div>

    </body>
</html>
