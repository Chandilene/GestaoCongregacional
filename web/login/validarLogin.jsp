<%-- 
    Document   : validarLogin
    Created on : 1 de dez. de 2026, 19:01:44
    Author     : chandilene
--%>
<%@page import="util.SenhaUtil"%>
<%@page import="model.Usuario"%>
<%@page import="DAO.UsuarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
    // Receber os dados enviados pelo formulário
    String email = request.getParameter("email");
    String senha = request.getParameter("senha");

    // Verificar se os campos foram preenchidos
    if (email == null || email.trim().isEmpty()
            || senha == null || senha.isEmpty()) {

        response.sendRedirect("../index.jsp?erro=campos");
        return;
    }

    // Criar o DAO
    UsuarioDAO usuarioDAO = new UsuarioDAO();

    // Buscar o usuário pelo e-mail
    Usuario usuario = usuarioDAO.buscarPorEmail(email.trim());

    // Verificar se o usuário existe, está ativo e se a senha está correta
    if (usuario != null && usuario.isAtivo()
            && SenhaUtil.verificarSenha(senha, usuario.getSenha())) {

        // Atualizar a data do último acesso
        usuarioDAO.atualizarUltimoAcesso(usuario.getIdUsuario());

        // Criar uma nova sessão
        session.invalidate();
        session = request.getSession(true);

        // Armazenar os dados do usuário na sessão
        session.setAttribute("idUsuario", usuario.getIdUsuario());
        session.setAttribute("nomeUsuario", usuario.getNome());
        session.setAttribute("emailUsuario", usuario.getEmail());

        // Redirecionar para o dashboard
        response.sendRedirect("../dashboard.jsp");

    } else {

        // Se os dados estiverem incorretos
        response.sendRedirect("../index.jsp?erro=login");
    }
%>
    </body>
</html>
