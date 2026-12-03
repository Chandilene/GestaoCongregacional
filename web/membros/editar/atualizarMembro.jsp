<%-- 
    Document   : atualizarMembro.jsp
    Created on : 23 de nov. de 2026, 14:18:23
    Author     : chandilene
--%>
<%@page import="java.time.LocalDate"%>
<%@page import="model.Membro"%>
<%@page import="DAO.MembroDAO"%>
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

            // recebe os dados do formulário
            Membro membro = new Membro(
                Integer.parseInt(request.getParameter("id")),
                request.getParameter("nome"),
                request.getParameter("cpf"),
                request.getParameter("rg"),
                LocalDate.parse(request.getParameter("dataNascimento")),
                request.getParameter("sexo"),
                request.getParameter("telefone"),
                request.getParameter("email"),
                request.getParameter("endereco"),
                request.getParameter("numero"),
                request.getParameter("bairro"),
                request.getParameter("cidade"),
                request.getParameter("estadoCivil"),
                LocalDate.parse(request.getParameter("dataEntrada")),
                request.getParameter("situacao")
            );

            // Instancia o DAO de membros
            MembroDAO dao = new MembroDAO();

            // Processa a alteração
            boolean resultado = dao.editar(membro);
         %>

        <div class="container py-5">

        <div class="card shadow-sm border-0 mx-auto" style="max-width: 650px;">

            <div class="card-body p-4 text-center">

                <% if (resultado) { %>

                    <div class="alert alert-success">
                        <h4 class="alert-heading">Membro atualizado!</h4>
                        Os dados foram alterados com sucesso.
                    </div>

                <% } else { %>

                    <div class="alert alert-danger">
                        <h4 class="alert-heading">Erro na atualização!</h4>
                        Não foi possível atualizar os dados do membro.
                    </div>

                <% } %>

                <p><strong>Identificador:</strong> <%= membro.getIdMembro() %></p>
                <p><strong>Nome:</strong> <%= membro.getNome() %></p>
                <p><strong>Telefone:</strong> <%= membro.getTelefone() %></p>
                <p><strong>Situação:</strong> <%= membro.getSituacao() %></p>

               
                    <a href="../listar/listarMembros.jsp" class="btn btn-primary mt-3">Voltar para membros</a>
                    
                

            </div>
        </div>

    </div>
    </body>
</html>
