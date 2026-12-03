<%-- 
    Document   : excluirPatrimonio
    Created on : 1 de dez. de 2026, 17:40:41
    Author     : mellissa
--%>
<%@page import="DAO.PatrimonioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir</title>
        <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
    </head>
    <body>
           <body>

        <%
            //recupera id
            int id = Integer.parseInt(request.getParameter("id"));

            PatrimonioDAO dao = new PatrimonioDAO();//instancia DAO

            boolean excluiu = dao.excluir(id); //chama metodo de excluir

            //redireciona conforme resultado
            if (excluiu) {
                response.sendRedirect("../listar/listarPatrimonios.jsp?sucesso=excluido");
            } else {
                response.sendRedirect("../listar/listarPatrimonios.jsp?erro=exclusao");
            }
        %>

    </body>
    </body>
</html>
