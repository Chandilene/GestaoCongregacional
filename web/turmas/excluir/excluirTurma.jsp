<%-- 
    Document   : excluirTurma
    Created on : 1 de dez. de 2026, 14:57:58
    Author     : mellissa
--%>
<%@page import="DAO.TurmaDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir turma</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">
    </head>
    <body>
        <%
        request.setCharacterEncoding("UTF-8");
    // Receber o ID da turma pela URL
        int id = Integer.parseInt(request.getParameter("id"));

        // Criar o objeto DAO
        TurmaDAO turmaDAO = new TurmaDAO();

        // Chamar o método para excluir a turma
        boolean sucesso = false;
        
        try {
        sucesso = turmaDAO.excluir(id);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        
        if (sucesso) {
            response.sendRedirect("../listar/listarTurmas.jsp?sucesso=excluido");
        } else {
            response.sendRedirect("../listar/listarTurmas.jsp?erro=exclusao");
        }
       
        %>
    </body>
</html>
