<%-- 
    Document   : listarMembros
    Created on : 20 de nov. de 2026, 14:17:07
    Author     : chandilene
--%>
<%@page import="java.util.List"%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Listagem de Membros</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="../../styles/dashboard.css" rel="stylesheet" type="text/css"/>
    </head>

<body class="bg-light">

    <div class="container-fluid">
        <div class="row">
            <!-- Menu reutilizavel -->
                <%@ include file="/WEB-INF/jspf/menu.jspf" %>

            <!-- Conteudo principal -->
            <main class="col-md-9 col-lg-10 p-0 d-flex flex-column min-vh-100">

                
                <div class="p-4 flex-grow-1">

                    <div class="card shadow-sm border-0">

                        <!-- header -->
                        <div class="card-header text-white p-4" style="background-color: #315780;">
                            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">

                                <div>
                                    <h3 class="mb-1">Gerenciamento de Membros</h3>
                                    <small>
                                        Consulte, cadastre e gerencie os membros da congregação.
                                    </small>
                                </div>

                                <a href="../cadastrar/formMembro.jsp"
                                   class="btn btn-light text-primary fw-semibold">
                                    + Cadastrar novo membro
                                </a>

                            </div>
                        </div>

                        <div class="card-body p-4">

                            <%
                                String sucesso = request.getParameter("sucesso");

                                if ("excluido".equals(sucesso)) {
                            %>

                                <div class="alert alert-success alert-dismissible fade show"
                                     role="alert">
                                    <strong>Sucesso!</strong> Membro excluído com sucesso.

                                    <button type="button" class="btn-close"
                                            data-bs-dismiss="alert"
                                            aria-label="Fechar"></button>
                                </div>

                            <%
                                }
                            %>
                            
                            <%
                                String erro = request.getParameter("erro");

                                if ("excluir".equals(erro)) {
                            %>

                                <div class="alert alert-danger alert-dismissible fade show"
                                     role="alert">

                                    <strong>Erro!</strong> Não foi possível excluir o membro.

                                    <button type="button" class="btn-close"
                                            data-bs-dismiss="alert"
                                            aria-label="Fechar"></button>

                                </div>

                            <%
                                }
                            %>

                            <%
                                //recupera da url
                                String busca = request.getParameter("busca");
                                //verifica se é nulo
                                if (busca == null) {
                                    busca = "";
                                }
                                
                                MembroDAO mem = new MembroDAO();//instancia o DAO
                                
                                List<Membro> membros;//inicia lista
                                
                                //se nome tiver espaços vazios
                                if (busca.trim().isEmpty()) {
                                    membros = mem.listarTodos();//lista todos os membros
                                } else {
                                    membros = mem.buscarPorNome(busca.trim());//busca os membros
                                }
                            %>
                            
                        <!-- form para pesquisar pelo nome -->
                        <form action="listarMembros.jsp" method="GET" class="mb-4">

                            <div class="row g-2">

                                <div class="col-md-9">

                                    <div class="input-group">

                                        <span class="input-group-text bg-light">
                                            <i class="bi bi-search"></i>
                                        </span>

                                        <input type="text"
                                               name="busca"
                                               class="form-control"
                                               placeholder="Pesquisar membro pelo nome..."
                                               value="<%= busca %>">

                                    </div>

                                </div>

                                <div class="col-md-3 d-flex gap-2">

                                    <button type="submit" class="btn text-white" style="background-color: #315780">
                                        <i class="bi bi-search me-1"></i>
                                        Pesquisar
                                    </button>

                                    <a href="listarMembros.jsp"
                                       class="btn btn-outline-secondary">
                                        <i class="bi bi-x-circle me-1"></i>
                                        Limpar
                                    </a>

                                </div>

                            </div>

                        </form>

                            <!-- numeros de membros na lista -->
                            <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">

                                <h5 class="mb-0 text-secondary">
                                     <%= busca.trim().isEmpty() ? "Membros cadastrados" : "Resultados da pesquisa" %>
                                </h5>

                                <span class="badge rounded-pill" style="background-color: #315780">
                                    Total: <%= membros.size() %>
                                </span>

                            </div>

                            <!-- table -->
                            <div class="table-responsive">

                                <table class="table table-hover table-striped align-middle">

                                    <thead class="table-primary">
                                        <tr>
                                            <th>Nome</th>
                                            <th>Data de nascimento</th>
                                            <th>Telefone</th>
                                            <th>Situação</th>
                                            <th class="text-center">Ações</th>
                                        </tr>
                                    </thead>

                                    <tbody>
                                        <!-- preenche as linhas da tabela com os membros -->
                                        <%
                                            for (Membro membro : membros) {
                                        %>

                                            <tr>
                                                <td class="fw-semibold">
                                                    <%= membro.getNome() %>
                                                </td>

                                                <td>
                                                    <%= membro.getDataNascimento() %>
                                                </td>

                                                <td>
                                                    <%= membro.getTelefone() %>
                                                </td>

                                                <td>
                                                    <% if ("Ativo".equals(membro.getSituacao())) { %>

                                                        <span class="badge bg-success">
                                                            Ativo
                                                        </span>

                                                    <% } else { %>

                                                        <span class="badge bg-secondary">
                                                            <%= membro.getSituacao() %>
                                                        </span>

                                                    <% } %>
                                                </td>

                                                <td class="text-center">

                                                    <div class="d-flex justify-content-center gap-1 flex-wrap">

                                                        <a href="visualizarMembro.jsp?id=<%= membro.getIdMembro() %>"
                                                           class="btn btn-info btn-sm text-white"
                                                            title="Visualizar">
                                                            <i class="bi bi-eye"></i>
                                                            
                                                        </a>

                                                        <a href="../editar/editarMembro.jsp?id=<%= membro.getIdMembro() %>"
                                                           class="btn btn-warning btn-sm"
                                                            title="Editar">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>

                                                        <button type="button"
                                                                class="btn btn-danger btn-sm"
                                                                data-bs-toggle="modal"
                                                                data-bs-target="#modalExcluir"
                                                                data-id="<%= membro.getIdMembro() %>"
                                                                data-nome="<%= membro.getNome() %>">
                                                            <i class="bi bi-trash"></i>
                                                        </button>

                                                    </div>

                                                </td>
                                            </tr>

                                        <%
                                            }
                                        %>

                                        <% if (membros.isEmpty()) { %>

                                            <tr>
                                                <td colspan="5"
                                                    class="text-center text-secondary py-4">
                                                    <%= busca.trim().isEmpty()
                                                        ? "Nenhum membro cadastrado."
                                                        : "Nenhum membro encontrado com esse nome." %>
                                                </td>
                                            </tr>

                                        <% } %>

                                    </tbody>

                                </table>

                            </div>

                        </div>
                    </div>

                </div>

            </main>

        </div>
    </div>

    <!-- Modal para confirmar exclusão -->
    <div class="modal fade" id="modalExcluir" tabindex="-1"
         aria-labelledby="tituloModalExcluir" aria-hidden="true">

        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title" id="tituloModalExcluir">
                        Confirmar exclusão
                    </h5>

                    <button type="button" class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Fechar"></button>
                </div>

                <div class="modal-body">
                    <p>
                        Tem certeza de que deseja excluir este membro?
                    </p>

                    <p class="fw-bold" id="nomeMembroExcluir"></p>

                    <p class="text-danger small mb-0">
                        Essa ação não poderá ser desfeita.
                    </p>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                            data-bs-dismiss="modal">
                        Cancelar
                    </button>

                    <a href="#" id="btnConfirmarExclusao"
                       class="btn btn-danger">
                        Sim, excluir
                    </a>
                </div>

            </div>
        </div>
    </div>

    <!-- javascript do bootstrap -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Javascript para abrir modal e fazer aparecer mensagem de sucesso -->
    <script>
        const modalExcluir = document.getElementById('modalExcluir');

        modalExcluir.addEventListener('show.bs.modal', function (event) {

            const botao = event.relatedTarget;

            const id = botao.getAttribute('data-id');
            const nome = botao.getAttribute('data-nome');

            document.getElementById('nomeMembroExcluir').textContent = nome;

            document.getElementById('btnConfirmarExclusao').href =
                '../excluir/excluirMembro.jsp?id=' + id;
        });

        // Fecha automaticamente a mensagem após 3 segundos
        const alerta = document.querySelector('.alert-success, .alert-danger');

        if (alerta) {
            setTimeout(function () {
                const mensagem = bootstrap.Alert.getOrCreateInstance(alerta);
                mensagem.close();
            }, 3000);
        }
    </script>

</body>
</html>

