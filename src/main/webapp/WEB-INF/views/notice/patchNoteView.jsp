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
				<p class="lead fw-normal text-white-50 mb-0">업데이트와 개선 내용을 확인하세요!</p>
			</div>
		</div>
	</header>

	<section class="py-5">
		<div class="container px-4 px-lg-5">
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
		<div class="closet-list-actions">
			<c:if test="${canWrite}">
				<div class="container px-4 px-lg-5">
					<div class="col-12 text-end">
						<button class="btn btn-primary btn-xl" type="button" onclick="location.href='${pageContext.request.contextPath}/patchNoteWriteView'">글작성</button>
					</div>
				</div>
			</c:if>
			<div class="pagination-container">
				<nav aria-label="Page navigation">
					<ul class="pagination justify-content-center">
						<c:if test="${searchVO.firstPage > 1}">
							<li class="page-item">
								<a class="page-link" href="<c:url value="/patchNoteView">
									<c:param name="curPage" value="${searchVO.firstPage - 1}"/>
									<c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
								</c:url>" aria-label="Previous">
									<span aria-hidden="true">&laquo;</span>
								</a>
							</li>
						</c:if>
						<c:forEach begin="${searchVO.firstPage}" end="${searchVO.lastPage}" var="i">
							<li class="page-item <c:if test="${i eq searchVO.curPage}">active</c:if>">
								<a class="page-link" href="<c:url value="/patchNoteView">
									<c:param name="curPage" value="${i}"/>
									<c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
								</c:url>">${i}</a>
							</li>
						</c:forEach>
						<c:if test="${searchVO.lastPage < searchVO.totalPageCount}">
							<li class="page-item">
								<a class="page-link" href="<c:url value="/patchNoteView">
									<c:param name="curPage" value="${searchVO.lastPage + 1}"/>
									<c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
								</c:url>" aria-label="Next">
									<span aria-hidden="true">&raquo;</span>
								</a>
							</li>
						</c:if>
					</ul>
				</nav>
			</div>
		</div>
	</section>

	<jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="${pageContext.request.contextPath}/js/scripts.js"></script>
</body>
</html>
