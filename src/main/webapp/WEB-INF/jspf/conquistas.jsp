<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="${empty sessionScope.locale ? 'pt_BR' : sessionScope.locale}" />
<fmt:setBundle basename="resources.message" />
<section class="activity-achievements-section">
<div class="container">
<div class="activity-section-heading">
<div class="lab-kicker">
<fmt:message key="ui.conquistasDescricao" />
</div>
<h2>
<fmt:message key="n2.conquistas" />
</h2>
</div>
<c:choose>
<c:when test="${empty conquistas}">
<div class="activity-achievement-empty">
<fmt:message key="n2.semConquistas" />
</div>
</c:when>
<c:otherwise>
<div class="activity-achievement-grid">
<c:forEach items="${conquistas}" var="c">
<article class="activity-achievement-card">
<span class="activity-achievement-symbol" aria-hidden="true">&#9733;</span>
<div>
<c:if test="${not empty c.data}">
<time datetime="${c.data}">
<c:out value="${c.data}" />
</time>
</c:if>
<h3>
<c:out value="${c.titulo}" />
</h3>
<c:if test="${not empty c.descricao}">
<p>
<c:out value="${c.descricao}" />
</p>
</c:if>
</div>
</article>
</c:forEach>
</div>
</c:otherwise>
</c:choose>
</div>
</section>