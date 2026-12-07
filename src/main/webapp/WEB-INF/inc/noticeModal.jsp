<%@ page pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/noticeModal.css">
<div id="noticeModal" class="notice-modal" hidden>
	<div class="notice-modal__overlay"></div>
	<div class="notice-modal__dialog" role="dialog" aria-modal="true" aria-labelledby="noticeModalTitle">
		<div class="notice-modal__header">
			<h2 id="noticeModalTitle" class="notice-modal__title"></h2>
			<button type="button" class="notice-modal__x" data-notice-close aria-label="&#45803;&#44592;">&times;</button>
		</div>
		<p id="noticeModalBody" class="notice-modal__body"></p>
		<div class="notice-modal__footer"></div>
	</div>
</div>
<script src="${pageContext.request.contextPath}/resources/js/noticeModal.js"></script>
