<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<c:set var="visitCnt" value="${empty todayVisitCount ? 0 : todayVisitCount}" />
<div class="daily-visit-counter" aria-live="polite">
	today : <fmt:formatNumber value="${visitCnt}" pattern="#,###"/>명
</div>
<style>
.daily-visit-counter {
	text-align: right;
	padding: 0 12px 8px;
	color: #adb5bd;
	font-size: 10pt;
	line-height: 1.2;
}
</style>
