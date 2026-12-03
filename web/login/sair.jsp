<%-- 
    Document   : sair
    Created on : 1 de dez. de 2026, 22:47:46
    Author     : chandilene
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Encerrar a sessão do usuário
    session.invalidate();

    // Redirecionar para a tela de login
    response.sendRedirect(request.getContextPath() + "/index.jsp");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
    </body>
</html>
