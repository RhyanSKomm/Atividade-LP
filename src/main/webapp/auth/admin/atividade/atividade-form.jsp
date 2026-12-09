<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<c:set var="adminAtivo" value="atividades" scope="request" />
<!doctype html>
<html lang="${empty sessionScope.locale ? 'pt-BR' : sessionScope.locale.language}">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>
<fmt:message key="ui.editorAtividade" /> · <fmt:message key="titulo.portal" />
</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/css/bootstrap.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admin-ui.css">
</head>
<body>
<jsp:include page="/WEB-INF/jspf/n2-admin-header.jsp" />
<main class="admin-main">
<div class="container ui-container">
<header class="ui-page-heading">
<div>
<div class="admin-eyebrow">
<fmt:message key="admin.gestao" />
</div>
<h1 class="admin-page-title">
<fmt:message key="ui.editorAtividade" />
</h1>
<p class="admin-page-description">
<fmt:message key="ui.editorDescricao" />
</p>
</div>
<div class="ui-heading-actions">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/atividades">
<fmt:message key="n2.voltar" />
</a>
</div>
</header>
<c:if test="${not empty erro or param.erro eq '1'}">
<div class="alert alert-danger ui-alert" role="alert">
<fmt:message key="n2.erro" />
</div>
</c:if>
<c:if test="${param.sucesso eq '1'}">
<div class="alert alert-success ui-alert" role="status">
<fmt:message key="n2.sucesso" />
</div>
</c:if>
<c:set var="secaoAtiva" value="${param.secao eq 'participantes' ? 'participantes' : param.secao eq 'conquistas' ? 'conquistas' : 'dados'}" />
<c:if test="${not empty atividade.id}">
<p class="ui-record-context">
<strong>
<c:out value="${atividade.titulo}" />
</strong>
<span>#<c:out value="${atividade.id}" />
</span>
</p>
</c:if>
<c:choose>
<c:when test="${not empty atividade.id}">
<ul class="nav ui-tabs" role="tablist" aria-label="<fmt:message key="ui.editorAtividade" />">
<li class="nav-item" role="presentation">
<button class="nav-link ${secaoAtiva eq 'dados' ? 'active' : ''}" id="aba-dados" data-bs-toggle="tab" data-bs-target="#dados" type="button" role="tab" aria-controls="dados" aria-selected="${secaoAtiva eq 'dados'}">
<fmt:message key="ui.dados" />
<span>01</span>
</button>
</li>
<li class="nav-item" role="presentation">
<button class="nav-link ${secaoAtiva eq 'participantes' ? 'active' : ''}" id="aba-participantes" data-bs-toggle="tab" data-bs-target="#participantes" type="button" role="tab" aria-controls="participantes" aria-selected="${secaoAtiva eq 'participantes'}">
<fmt:message key="participacao.participantes" />
<span>${participacoes.size()}</span>
</button>
</li>
<li class="nav-item" role="presentation">
<button class="nav-link ${secaoAtiva eq 'conquistas' ? 'active' : ''}" id="aba-conquistas" data-bs-toggle="tab" data-bs-target="#conquistas" type="button" role="tab" aria-controls="conquistas" aria-selected="${secaoAtiva eq 'conquistas'}">
<fmt:message key="n2.conquistas" />
<span>${conquistas.size()}</span>
</button>
</li>
</ul>
</c:when>
<c:otherwise>
<div class="ui-notice mb-4">
<fmt:message key="ui.salvarAntes" />
</div>
</c:otherwise>
</c:choose>
<div class="tab-content">
<section class="tab-pane fade ${secaoAtiva eq 'dados' or empty atividade.id ? 'show active' : ''}" id="dados" role="tabpanel" aria-labelledby="aba-dados">
<form class="ui-card" method="post" action="${pageContext.request.contextPath}/atividades" accept-charset="UTF-8">
<input type="hidden" name="id" value="${atividade.id}">
<section class="ui-section">
<div class="ui-section-heading">
<h2>
<fmt:message key="admin.informacoesAtividade" />
</h2>
<p>
<fmt:message key="admin.informacoesAtividadeDescricao" />
</p>
</div>
<div class="ui-grid">
<div class="ui-field-wide">
<div class="ui-field">
<label for="titulo">
<fmt:message key="atividade.titulo" />
</label>
<input class="form-control" id="titulo" name="titulo" type="text" value="<c:out value='${atividade.titulo}' />" required maxlength="180">
</div>
</div>
<div class="ui-field">
<label for="tipo">
<fmt:message key="atividade.tipo" />
</label>
<select class="form-select" name="tipo" id="tipo" required>
<option value="" disabled ${empty atividade.tipo ? 'selected' : ''}>
<fmt:message key="ui.selecione" />
</option>
<option value="projeto" ${atividade.tipo eq 'projeto' ? 'selected' : ''}>
<fmt:message key="admin.tipoProjeto" />
</option>
<option value="estágio" ${atividade.tipo eq 'estágio' ? 'selected' : ''}>
<fmt:message key="admin.tipoEstagio" />
</option>
<option value="tarefa" ${atividade.tipo eq 'tarefa' ? 'selected' : ''}>
<fmt:message key="admin.tipoTarefa" />
</option>
<option value="oficina" ${atividade.tipo eq 'oficina' ? 'selected' : ''}>
<fmt:message key="admin.tipoOficina" />
</option>
<option value="palestra" ${atividade.tipo eq 'palestra' ? 'selected' : ''}>
<fmt:message key="admin.tipoPalestra" />
</option>
<option value="evento" ${atividade.tipo eq 'evento' ? 'selected' : ''}>
<fmt:message key="admin.tipoEvento" />
</option>
<option value="competição" ${atividade.tipo eq 'competição' ? 'selected' : ''}>
<fmt:message key="admin.tipoCompeticao" />
</option>
<option value="visita" ${atividade.tipo eq 'visita' ? 'selected' : ''}>
<fmt:message key="admin.tipoVisita" />
</option>
</select>
</div>
<div class="ui-field">
<label for="situacao">
<fmt:message key="atividade.situacao" />
</label>
<select class="form-select" name="situacao" id="situacao" required>
<option value="" disabled ${empty atividade.situacao ? 'selected' : ''}>
<fmt:message key="ui.selecione" />
</option>
<option value="planejada" ${atividade.situacao eq 'planejada' ? 'selected' : ''}>
<fmt:message key="admin.situacaoPlanejada" />
</option>
<option value="em andamento" ${atividade.situacao eq 'em andamento' ? 'selected' : ''}>
<fmt:message key="admin.situacaoEmAndamento" />
</option>
<option value="concluída" ${atividade.situacao eq 'concluída' ? 'selected' : ''}>
<fmt:message key="admin.situacaoConcluida" />
</option>
</select>
</div>
<div class="ui-field-wide">
<div class="ui-field">
<label for="descricao">
<fmt:message key="atividade.descricao" />
</label>
<textarea class="form-control" id="descricao" name="descricao" rows="4" >
<c:out value="${atividade.descricao}" />
</textarea>
</div>
</div>
</div>
</section>
<section class="ui-section">
<div class="ui-section-heading">
<h2>
<fmt:message key="admin.datasResponsavel" />
</h2>
</div>
<div class="ui-grid">
<div class="ui-field">
<label for="dataInicio">
<fmt:message key="atividade.dataInicio" />
</label>
<input class="form-control" id="dataInicio" name="dataInicio" type="date" value="<c:out value='${atividade.dataInicio}' />" required>
</div>
<div class="ui-field">
<label for="dataFim">
<fmt:message key="atividade.dataFim" />
</label>
<input class="form-control" id="dataFim" name="dataFim" type="date" value="<c:out value='${atividade.dataFim}' />" >
</div>
<div class="ui-field-wide ui-field">
<label for="coordenadorId">
<fmt:message key="n2.coordenador" />
</label>
<select class="form-select" id="coordenadorId" name="coordenadorId" required>
<option value="">
<fmt:message key="ui.selecione" />
</option>
<c:forEach items="${coordenadores}" var="c">
<option value="${c.id}" ${atividade.coordenadorId eq c.id ? 'selected' : ''}>
<c:out value="${c.nome}" />
</option>
</c:forEach>
</select>
</div>
</div>
</section>
<section class="ui-section">
<div class="ui-section-heading">
<h2>
<fmt:message key="ui.periodos" />
</h2>
</div>
<c:choose>
<c:when test="${empty periodos}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="admin.semPeriodos" />
</p>
</div>
</c:when>
<c:otherwise>
<div class="ui-period-grid">
<c:forEach items="${periodos}" var="p">
<div class="ui-period">
<input type="checkbox" id="periodo${p.id}" name="periodos" value="${p.id}" ${not empty periodosSelecionados and periodosSelecionados.contains(p.id) ? 'checked' : ''}>
<label for="periodo${p.id}">
<strong>
<c:out value="${p.ano}" />
</strong>
<small>
<c:out value="${p.semestre}" /> · <fmt:message key="n2.semestre" />
</small>
</label>
</div>
</c:forEach>
</div>
<p class="ui-help">
<fmt:message key="admin.periodosAjuda" />
</p>
</c:otherwise>
</c:choose>
</section>
<div class="ui-form-footer">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/atividades">
<fmt:message key="geral.cancelar" />
</a>
<button class="ui-button" type="submit">
<fmt:message key="n2.salvar" />
</button>
</div>
</form>
</section>
<c:if test="${not empty atividade.id}">
<section class="tab-pane fade ${secaoAtiva eq 'participantes' ? 'show active' : ''}" id="participantes" role="tabpanel" aria-labelledby="aba-participantes">
<jsp:include page="/WEB-INF/jspf/atividade-participantes.jsp" />
</section>
<section class="tab-pane fade ${secaoAtiva eq 'conquistas' ? 'show active' : ''}" id="conquistas" role="tabpanel" aria-labelledby="aba-conquistas">
<jsp:include page="/WEB-INF/jspf/atividade-conquistas.jsp" />
</section>
</c:if>
</div>
<footer class="admin-footer">
<fmt:message key="titulo.portal" /> · IFMS Campus Campo Grande</footer>
</div>
</main>
<script src="${pageContext.request.contextPath}/resources/bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js">
</script>
<script src="${pageContext.request.contextPath}/resources/js/admin-ui.js">
</script>
</body>
</html>