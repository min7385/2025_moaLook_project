<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
	<title>moaLook</title>
	<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
	<link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet" />
</head>
<body class="d-flex flex-column">
	<jsp:include page="/WEB-INF/inc/top.jsp"></jsp:include>

	<header class="bg-dark page-header">
		<div class="container px-4 px-lg-5">
			<div class="text-center text-white">
				<h1 class="display-4 fw-bolder">패치노트</h1>
			</div>
		</div>
	</header>

	<section class="py-5">
		<div class="container px-4 px-lg-5">
			<c:if test="${canWrite}">
				<div class="text-end mb-3">
					<a class="btn btn-dark" href="${pageContext.request.contextPath}/patchNoteWriteView">작성</a>
				</div>
			</c:if>
			<c:if test="${empty patchNoteList}">
				<p class="text-center text-muted mb-0">등록된 패치노트가 없습니다.</p>
			</c:if>
			<c:forEach items="${patchNoteList}" var="note">
				<div class="border-bottom py-3">
					<div class="d-flex justify-content-between gap-3">
						<h2 class="h5 mb-1">
							<a href="${pageContext.request.contextPath}/patchNoteDetailView?noticeNo=${note.noticeNo}" class="text-decoration-none text-dark">
								<c:out value="${note.noticeTitle}"/>
							</a>
						</h2>
						<span class="text-muted"><c:out value="${note.createDate}"/></span>
					</div>
					<c:if test="${not empty note.noticeVersion}">
						<p class="mb-0 text-muted"><c:out value="${note.noticeVersion}"/></p>
					</c:if>
				</div>
			</c:forEach>
		</div>
	</section>
</body>
</html>
