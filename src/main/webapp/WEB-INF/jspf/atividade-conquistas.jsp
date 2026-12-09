<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<section class="ui-card">
<div class="ui-card-heading">
<div>
<h2>
<fmt:message key="n2.conquistas" />
</h2>
<p>
<fmt:message key="ui.conquistasDescricao" />
</p>
</div>
<button class="ui-button ui-button-small" type="button" data-bs-toggle="collapse" data-bs-target="#novaConquista" aria-expanded="false" aria-controls="novaConquista">
<fmt:message key="ui.novaConquista" />
</button>
</div>
<div class="collapse ${not empty conquista or param.erro eq '1' ? 'show' : ''}" id="novaConquista">
<form class="ui-section" method="post" action="${pageContext.request.contextPath}/conquistas">
<input type="hidden" name="atividadeId" value="${atividade.id}">
<input type="hidden" name="id" value="${conquista.id}">
<div class="ui-grid">
<div class="ui-field">
<label for="tituloConquista">
<fmt:message key="n2.titulo" />
</label>
<input class="form-control" id="tituloConquista" name="titulo" type="text" value="<c:out value='${conquista.titulo}' />" required maxlength="180">
</div>
<div class="ui-field">
<label for="data">
<fmt:message key="n2.data" />
</label>
<input class="form-control" id="data" name="data" type="date" value="<c:out value='${conquista.data}' />" >
</div>
<div class="ui-field-wide">
<div class="ui-field">
<label for="descricaoConquista">
<fmt:message key="n2.descricao" />
</label>
<textarea class="form-control" id="descricaoConquista" name="descricao" rows="4" >
<c:out value="${conquista.descricao}" />
</textarea>
</div>
</div>
</div>
<div class="ui-actions mt-3">
<button class="ui-button" type="submit">
<fmt:message key="n2.salvar" />
</button>
<c:if test="${not empty conquista}">
<a class="ui-button ui-button-secondary" href="${pageContext.request.contextPath}/atividades?acao=editar&amp;id=${atividade.id}&amp;secao=conquistas">
<fmt:message key="geral.cancelar" />
</a>
</c:if>
</div>
</form>
</div>
<c:choose>
<c:when test="${empty conquistas}">
<div class="ui-empty">
<span class="ui-empty-mark" aria-hidden="true">—</span>
<p>
<fmt:message key="n2.semConquistas" />
</p>
</div>
</c:when>
<c:otherwise>
<div class="table-responsive">
<table class="table ui-table">
<thead>
<tr>
<th>
<fmt:message key="n2.titulo" />
</th>
<th>
<fmt:message key="n2.data" />
</th>
<th>
<fmt:message key="n2.descricao" />
</th>
<th class="text-end">
<fmt:message key="n2.acoes" />
</th>
</tr>
</thead>
<tbody>
<c:forEach items="${conquistas}" var="c">
<tr data-row-link>
<td>
<a class="ui-table-main" data-primary-link data-bs-toggle="collapse" href="#detalheConquista${c.id}" role="button" aria-expanded="false" aria-controls="detalheConquista${c.id}">
<c:out value="${c.titulo}" />
</a>
</td>
<td>
<c:out value="${c.data}" />
</td>
<td>
<span class="ui-table-sub">
<c:out value="${c.descricao}" />
</span>
</td>
<td>
<div class="ui-actions">
<a class="ui-button ui-button-small ui-button-secondary" href="${pageContext.request.contextPath}/atividades?acao=editar&amp;id=${atividade.id}&amp;secao=conquistas&amp;conquistaId=${c.id}">
<fmt:message key="ui.editar" />
</a>
<button type="button" class="ui-button ui-button-small ui-button-danger" data-bs-toggle="modal" data-bs-target="#excluirConquista${c.id}">
<fmt:message key="geral.excluir" />
</button>
</div>
</td>
</tr>
<tr id="detalheConquista${c.id}" class="collapse">
<td colspan="4">
<div class="ui-detail-list">
<div>
<strong>
<c:out value="${c.titulo}" />
</strong>
<p class="ui-muted">
<c:out value="${c.data}" />
</p>
</div>
<p class="ui-muted">
<c:out value="${c.descricao}" />
</p>
</div>
</td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
</c:otherwise>
</c:choose>
</section>
<c:forEach items="${conquistas}" var="c">
<div class="modal fade ui-delete-modal" id="excluirConquista${c.id}" tabindex="-1" aria-labelledby="excluirConquista${c.id}-titulo" aria-hidden="true">
<div class="modal-dialog modal-dialog-centered">
<div class="modal-content">
<div class="modal-body">
<span class="ui-empty-mark" aria-hidden="true">!</span>
<h2 id="excluirConquista${c.id}-titulo">
<fmt:message key="ui.excluirConquista" />
</h2>
<p>
<fmt:message key="ui.excluirConquistaTexto" /> <strong>
<c:out value="${c.titulo}" />
</strong>.</p>
</div>
<div class="modal-footer">
<button type="button" class="ui-button ui-button-secondary" data-bs-dismiss="modal">
<fmt:message key="geral.cancelar" />
</button>
<form method="post" action="${pageContext.request.contextPath}/conquistas">
<input type="hidden" name="atividadeId" value="${atividade.id}">
<input type="hidden" name="id" value="${c.id}">
<button class="ui-button ui-button-danger" name="acao" value="excluir">
<fmt:message key="geral.excluir" />
</button>
</form>
</div>
</div>
</div>
</div>
</c:forEach>