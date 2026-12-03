<%-- 
    Document   : excluirAluno
    Created on : 26 de nov. de 2026, 19:51:58
    Author     : chandilene
--%>
<%@page import="DAO.AlunoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> <%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir Aluno</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body>
        <%
            request.setCharacterEncoding("UTF-8");

            // Recebe o ID do aluno
            int id = Integer.parseInt(request.getParameter("id"));

            // Instancia o DAO
            AlunoDAO dao = new AlunoDAO();

            // Exclui o aluno
            boolean resultado = dao.excluir(id);

            // Redireciona para a listagem
            if (resultado) {
                response.sendRedirect("../listar/listarAlunos.jsp?sucesso=excluido");
            } else {
                response.sendRedirect("../listar/listarAlunos.jsp?erro=exclusao");
            }
        %>
    </body>
</html>
