<%-- 
    Document   : listarTurmas
    Created on : 27 de nov. de 2026, 14:29:11
    Author     : mellissa
--%>
<%@page import="java.util.List"%>
<%@page import="DAO.TurmaDAO"%>
<%@page import="model.Turma"%>
<%@page import="DAO.MembroDAO"%>
<%@page import="model.Membro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Listar Turmas da EBD</title>
         <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/assets/favicon.svg"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
              rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <link href="${pageContext.request.contextPath}/styles/dashboard.css"
              rel="stylesheet" type="text/css"/>
    </head>
    <body class="bg-light">
        <%
            TurmaDAO turmaDAO = new TurmaDAO();//instancia o DAO

            List<Turma> turmas = turmaDAO.listarTodos();//chama metodo
            
            MembroDAO membroDAO = new MembroDAO();//instancia DAO de membro
        %>
        <div class="container-fluid">
        <div class="row">

           <!-- Menu reutilizavel -->
            <%@ include file="/WEB-INF/jspf/menu.jspf" %>

            <main class="col-md-9 col-lg-10 p-0 d-flex flex-column min-vh-100">

                <div class="p-4 flex-grow-1">

                    <div class="card shadow-sm border-0">

                        <div class="card-header text-white p-3" style="background-color: #315780">
                            <div class="d-flex justify-content-between align-items-center">

                                <div>
                                    <h4 class="mb-1">
                                        <i class="bi bi-people-fill me-2"></i>
                                        Gerenciamento de Turmas
                                    </h4>

                                    <small>Consulte e gerencie as turmas da Escola Bíblica Dominical.</small>
                                </div>

                                <a href="../cadastrar/formTurma.jsp" class="btn btn-light">
                                    <i class="bi bi-plus-circle me-1"></i>
                                    Nova Turma
                                </a>

                            </div>
                        </div>

                        <div class="card-body">
                            <%
                                String sucesso = request.getParameter("sucesso");
                                String erro = request.getParameter("erro");

                                if ("excluido".equals(sucesso)) {
                            %>

                                <div class="alert alert-success alert-dismissible fade show"
                                     role="alert">

                                    <strong>Sucesso!</strong> Turma excluída com sucesso.

                                    <button type="button" class="btn-close"
                                            data-bs-dismiss="alert"
                                            aria-label="Fechar"></button>
                                </div>

                            <%
                                }

                                if ("exclusao".equals(erro)) {
                            %>

                                <div class="alert alert-danger alert-dismissible fade show"
                                     role="alert">

                                    <strong>Atenção!</strong>
                                    Não foi possível excluir a turma. Verifique se existem alunos matriculados nela.

                                    <button type="button" class="btn-close"
                                            data-bs-dismiss="alert"
                                            aria-label="Fechar"></button>
                                </div>

                            <%
                                }
                            %>

                            <div class="table-responsive">

                                <table class="table table-hover table-bordered align-middle">

                                    <thead class="table-light">
                                        <tr>
                                            <th>Nome da Turma</th>
                                            <th>Faixa Etária</th>
                                            <th>Professor</th>
                                            <th>Dia da Aula</th>
                                            <th>Horário</th>
                                            <th>Sala</th>
                                            <th>Situação</th>
                                            <th>Ações</th>
                                        </tr>
                                    </thead>

                                    <tbody>
                                        <% if (turmas.isEmpty()) { //se não tiver turmas %>

                                            <tr>
                                                <td colspan="8" class="text-center text-muted py-4">
                                                    <i class="bi bi-info-circle me-2"></i>
                                                    Nenhuma turma cadastrada.
                                                </td>
                                            </tr>

                                        <% } else { %>

                                        <%
                                            //monta as linhas da tabela com as turmas
                                            for (Turma turma : turmas) {
                                                //recupera o professor
                                                Membro professor = membroDAO.buscarPorId(turma.getProfessorId());
                                        %>
                                        

                                            <tr>

                                                <td><%= turma.getNome() %></td>

                                                <td><%= turma.getFaixaEtaria() %></td>

                                                <td>
                                                    <%= professor != null ? professor.getNome() : "Não encontrado" %>
                                                </td>

                                                <td><%= turma.getDiaAula() %></td>

                                                <td>
                                                    <%= turma.getHorarioInicio() %> às
                                                    <%= turma.getHorarioFim() %>
                                                </td>

                                                <td>
                                                    <%= turma.getSala() != null ? turma.getSala() : "-" %>
                                                </td>

                                                <td>
                                                    <% if (turma.isAtiva()) { %>
                                                        <span class="badge bg-success">Ativa</span>
                                                    <% } else { %>
                                                        <span class="badge bg-secondary">Inativa</span>
                                                    <% } %>
                                                </td>

                                                <td>
                                                    <div class="d-flex gap-2">
                                                     
                                                        <a href="visualizarTurma.jsp?id=<%= turma.getIdTurma() %>"
                                                           class="btn btn-sm btn-info text-white"
                                                           title="Visualizar">
                                                            <i class="bi bi-eye"></i>
                                                        </a>

                                                        <a href="../editar/formEditarTurma.jsp?id=<%= turma.getIdTurma() %>"
                                                           class="btn btn-sm btn-warning"
                                                           title="Editar">
                                                            <i class="bi bi-pencil"></i>
                                                        </a>

                                                        <button type="button"
                                                                class="btn btn-danger btn-sm"
                                                                title="Excluir"
                                                                data-bs-toggle="modal"
                                                                data-bs-target="#modalExcluirTurma"
                                                                data-id="<%= turma.getIdTurma() %>"
                                                                data-nome="<%= turma.getNome() %>">
                                                            <i class="bi bi-trash"></i>
                                                        </button>

                                                    </div>
                                                </td>

                                            </tr>

                                        <%
                                            }
                                        %>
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
              <!-- Modal de confirmação de exclusão -->
        <div class="modal fade" id="modalExcluirTurma" tabindex="-1"
             aria-labelledby="tituloModalExcluirTurma" aria-hidden="true">

            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title" id="tituloModalExcluirTurma">
                            Confirmar exclusão
                        </h5>

                        <button type="button" class="btn-close"
                                data-bs-dismiss="modal"
                                aria-label="Fechar"></button>
                    </div>

                    <div class="modal-body">
                        <p>Tem certeza de que deseja excluir esta turma?</p>

                        <p class="fw-bold" id="nomeTurmaExcluir"></p>

                        <p class="text-danger small mb-0">
                            Essa ação não poderá ser desfeita.
                        </p>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancelar
                        </button>

                        <a href="#" id="btnConfirmarExclusaoTurma"
                           class="btn btn-danger">
                            Sim, excluir
                        </a>
                    </div>

                </div>
            </div>
        </div>
              
              <!-- Bootstrap Javascript -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Configura o modal de exclusão
            const modalExcluirTurma = document.getElementById('modalExcluirTurma');

            modalExcluirTurma.addEventListener('show.bs.modal', function (event) {

                const botao = event.relatedTarget;

                const id = botao.getAttribute('data-id');
                const nome = botao.getAttribute('data-nome');

                // Mostra o nome da turma no modal
                document.getElementById('nomeTurmaExcluir').textContent = nome;

                // Define o endereço da página que realizará a exclusão
                document.getElementById('btnConfirmarExclusaoTurma').href =
                    '../excluir/excluirTurma.jsp?id=' + id;
            });

            // Faz as mensagens desaparecerem depois de 3 segundos
            document.querySelectorAll('.alert-success, .alert-danger').forEach(function (alerta) {

                setTimeout(function () {
                    const mensagem = bootstrap.Alert.getOrCreateInstance(alerta);
                    mensagem.close();
                }, 3000);

            });
        </script>
    </body>
</html>
