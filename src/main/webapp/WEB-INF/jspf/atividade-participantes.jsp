<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<section class="ui-card">
<div class="ui-card-heading">
<div>
<h2>
<fmt:message key="participacao.participantes" />
</h2>
<p>
<fmt:message key="ui.participantesDescricao" />
</p>
</div>
<button class="ui-button ui-button-small" type="button" data-bs-toggle="collapse" data-bs-target="#novoParticipante" aria-expanded="false" aria-controls="novoParticipante">
<fmt:message key="n2.vincular" />
</button>
</div>
<div class="collapse ${param.erro eq '1' ? 'show' : ''}" id="novoParticipante">
<form class="ui-section" method="post" action="${pageContext.request.contextPath}/participacoes">
<input type="hidden" name="atividadeId" value="${atividade.id}">
<div class="ui-grid">
<div class="ui-field">
<label for="novo-estudante">
<fmt:message key="n2.estudante" />
</label>
<select id="novo-estudante" name="estudanteId" class="form-select" required>
<option value="">
<fmt:message key="ui.selecione" />
</option>
<c:forEach items="${estudantes}" var="e">
<c:if test="${e.ativo}">
<option value="${e.id}">
<c:out value="${e.nome}" />
</option>
</c:if>
</c:forEach>
</select>
</div>
<div class="ui-field">
<label for="funcao">
<fmt:message key="n2.funcao" />
</label>
<input class="form-control" id="funcao" name="funcao" type="text"  maxlength="100">
</div>
<div class="ui-field-wide">
<div class="ui-field">
<label for="descricaoContribuicao">
<fmt:message key="n2.contribuicao" />
</label>
<textarea class="form-control" id="descricaoContribuicao" name="descricaoContribuicao" rows="4" >
</textarea>
</div>
</div>
</div>
<div class="ui-actions mt-3">
<button class="ui-button" type="submit">
<fmt:message key="n2.vincular" />
</button>
</div>
</form>
</div>
<c:choose>
<c:when test="${empty participacoes}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="n2.semEstudantes" />
</p>
</div>
</c:when>
<c:otherwise>
<div class="table-responsive">
<table class="table ui-table">
<thead>
<tr>
<th>
<fmt:message key="n2.estudante" />
</th>
<th>
<fmt:message key="n2.funcao" />
</th>
<th>
<fmt:message key="n2.contribuicao" />
</th>
<th class="text-end">
<fmt:message key="n2.acoes" />
</th>
</tr>
</thead>
<tbody>
<c:forEach items="${participacoes}" var="p">
<tr data-row-link>
<td>
<a data-primary-link class="ui-table-main" href="${pageContext.request.contextPath}/public/estudante?id=${p.estudanteId}">
<c:out value="${p.estudanteNome}" />
</a>
</td>
<td>
<c:out value="${p.funcao}" />
</td>
<td>
<span class="ui-table-sub">
<c:out value="${p.descricaoContribuicao}" />
</span>
</td>
<td>
<div class="ui-actions">
<button class="ui-button ui-button-small ui-button-secondary" type="button" data-bs-toggle="collapse" data-bs-target="#editarParticipante${p.estudanteId}" aria-expanded="false" aria-controls="editarParticipante${p.estudanteId}">
<fmt:message key="ui.editar" />
</button>
<button class="ui-button ui-button-small ui-button-danger" type="button" data-bs-toggle="modal" data-bs-target="#removerParticipante${p.estudanteId}">
<fmt:message key="ui.remover" />
</button>
</div>
</td>
</tr>
<tr class="collapse" id="editarParticipante${p.estudanteId}">
<td colspan="4" class="p-0">
<form class="ui-inline-editor" method="post" action="${pageContext.request.contextPath}/participacoes">
<input type="hidden" name="acao" value="editar">
<input type="hidden" name="atividadeId" value="${atividade.id}">
<input type="hidden" name="estudanteId" value="${p.estudanteId}">
<div class="ui-grid">
<div class="ui-field">
<label for="funcao-${p.estudanteId}">
<fmt:message key="n2.funcao" />
</label>
<input class="form-control" id="funcao-${p.estudanteId}" name="funcao" maxlength="100" value="<c:out value='${p.funcao}' />">
</div>
<div class="ui-field">
<label for="contribuicao-${p.estudanteId}">
<fmt:message key="n2.contribuicao" />
</label>
<textarea class="form-control" id="contribuicao-${p.estudanteId}" name="descricaoContribuicao" rows="3">
<c:out value="${p.descricaoContribuicao}" />
</textarea>
</div>
</div>
<div class="ui-actions">
<button class="ui-button" type="submit">
<fmt:message key="n2.salvar" />
</button>
<button type="button" class="ui-button ui-button-secondary" data-bs-toggle="collapse" data-bs-target="#editarParticipante${p.estudanteId}">
<fmt:message key="geral.cancelar" />
</button>
</div>
</form>
</td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
</c:otherwise>
</c:choose>
</section>
<c:forEach items="${participacoes}" var="p">
<div class="modal fade ui-delete-modal" id="removerParticipante${p.estudanteId}" tabindex="-1" aria-labelledby="removerParticipante${p.estudanteId}-titulo" aria-hidden="true">
<div class="modal-dialog modal-dialog-centered">
<div class="modal-content">
<div class="modal-body">
<span class="ui-empty-mark" aria-hidden="true">!</span>
<h2 id="removerParticipante${p.estudanteId}-titulo">
<fmt:message key="ui.removerParticipante" />
</h2>
<p>
<fmt:message key="ui.removerParticipanteTexto" /> <strong>
<c:out value="${p.estudanteNome}" />
</strong>.</p>
</div>
<div class="modal-footer">
<button type="button" class="ui-button ui-button-secondary" data-bs-dismiss="modal">
<fmt:message key="geral.cancelar" />
</button>
<form method="post" action="${pageContext.request.contextPath}/participacoes">
<input type="hidden" name="atividadeId" value="${atividade.id}">
<input type="hidden" name="estudanteId" value="${p.estudanteId}">
<button class="ui-button ui-button-danger" name="acao" value="excluir">
<fmt:message key="ui.remover" />
</button>
</form>
</div>
</div>
</div>
</div>
</c:forEach>