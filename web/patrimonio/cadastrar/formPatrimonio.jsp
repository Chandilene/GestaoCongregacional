<%-- 
    Document   : formPatrimonio
    Created on : 1 de dez. de 2026, 16:17:20
    Author     : mellissa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- jspf que verifica se tem um usuario logado antes de exibir a tela --%>
<%@ include file="/WEB-INF/jspf/verificarLogin.jspf" %> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastrar um Patrimônio</title>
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

                <!-- main -->
                <main class="col-md-9 col-lg-10 p-0 min-vh-100">

                    <div class="p-4">

                        <div class="card shadow-sm border-0">

                            <!-- header -->
                            <div class="card-header text-white p-4" style="background-color: #315780">

                                <h3 class="mb-1">Cadastro de Patrimônio</h3>

                                <small>
                                    Preencha os dados para cadastrar um novo patrimônio.
                                </small>

                            </div>

                            <div class="card-body p-4">

                                <form action="cadastrarPatrimonio.jsp" method="POST">

                                    
                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-box-seam me-2"></i>
                                        Identificação do patrimônio
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="nome">Nome do patrimônio:</label>
                                            <input class="form-control" type="text" name="nome" id="nome" required>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="categoria">Categoria:</label>
                                            <select class="form-select" name="categoria" id="categoria" required>
                                                <option value="">Selecione</option>
                                                <option value="Móveis">Móveis</option>
                                                <option value="Eletrônicos">Eletrônicos</option>
                                                <option value="Instrumentos musicais">Instrumentos musicais</option>
                                                <option value="Equipamentos">Equipamentos</option>
                                                <option value="Outros">Outros</option>
                                            </select>
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <label class="form-label" for="descricao">Descrição:</label>
                                            <textarea class="form-control" name="descricao" id="descricao" rows="3"></textarea>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="marca">Marca:</label>
                                            <input class="form-control" type="text" name="marca" id="marca">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="modelo">Modelo:</label>
                                            <input class="form-control" type="text" name="modelo" id="modelo">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="numeroSerie">Número de série:</label>
                                            <input class="form-control" type="text" name="numeroSerie" id="numeroSerie">
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-cart-check me-2"></i>
                                        Informações de aquisição
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="quantidade">Quantidade:</label>
                                            <input class="form-control" type="number" name="quantidade" id="quantidade" min="1" required>
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="valorUnitario">Valor unitário (R$):</label>
                                            <input class="form-control" type="number" name="valorUnitario" id="valorUnitario" min="0" step="0.01">
                                        </div>

                                        <div class="col-md-4 mb-3">
                                            <label class="form-label" for="dataAquisicao">Data de aquisição:</label>
                                            <input class="form-control" type="date" name="dataAquisicao" id="dataAquisicao">
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <label class="form-label" for="fornecedor">Fornecedor:</label>
                                            <input class="form-control" type="text" name="fornecedor" id="fornecedor">
                                        </div>

                                    </div>

                                    <hr>

                                    <h5 class="text-primary mb-3">
                                        <i class="bi bi-geo-alt me-2"></i>
                                        Localização e conservação
                                    </h5>

                                    <div class="row">

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="estadoConservacao">Estado de conservação:</label>
                                            <select class="form-select" name="estadoConservacao" id="estadoConservacao" required>
                                                <option value="">Selecione</option>
                                                <option value="Novo">Novo</option>
                                                <option value="Bom">Bom</option>
                                                <option value="Regular">Regular</option>
                                                <option value="Ruim">Ruim</option>
                                            </select>
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label" for="localizacao">Localização:</label>
                                            <input class="form-control" type="text" name="localizacao" id="localizacao">
                                        </div>

                                        <div class="col-md-12 mb-3">
                                            <label class="form-label" for="observacoes">Observações:</label>
                                            <textarea class="form-control" name="observacoes" id="observacoes" rows="3"></textarea>
                                        </div>

                                    </div>

                                    <hr>

                                    <div class="d-flex justify-content-between flex-wrap gap-2">

                                        <a href="../listar/listarPatrimonios.jsp"
                                           class="btn btn-outline-secondary">
                                            <i class="bi bi-arrow-left me-1"></i>
                                            Voltar
                                        </a>

                                        <button type="submit" class="btn btn-primary">
                                            <i class="bi bi-plus-circle me-1"></i>
                                            Cadastrar patrimônio
                                        </button>

                                    </div>
 
                                </form>

                            </div>
                        </div>

                    </div>

                </main>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
