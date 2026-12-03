<%-- 
    Document   : excluirMembro.
    Created on : 23 de nov. de 2026, 14:30:40
    Author     : chandilene
--%>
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
    </head>
    <body>
        <%
            //recupera o id
            int id = Integer.parseInt(request.getParameter("id"));
            //instancia o DAO
            MembroDAO dao = new MembroDAO();
            //acessa o metodo de excluir
            boolean excluiu = dao.excluir(id);
            //direciona conforme o resultado
            if (excluiu) {
                response.sendRedirect("../listar/listarMembros.jsp?sucesso=excluido");
            } else {
                response.sendRedirect("../listar/listarMembros.jsp?erro=excluir");
            }
        %>
    </body>
</html>
