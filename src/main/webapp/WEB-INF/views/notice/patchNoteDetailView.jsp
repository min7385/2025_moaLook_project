<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
		<meta name="description" content="" />
		<meta name="author" content="" />
		<title>moaLook</title>
		<link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
		<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
		<link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet" />
	</head>
	<body class="d-flex flex-column min-vh-100">

		<jsp:include page="/WEB-INF/inc/top.jsp"></jsp:include>

		<header class="bg-dark page-header">
			<div class="container px-4 px-lg-5">
				<div class="text-center text-white">
					<h1 class="display-4 fw-bolder">패치노트</h1>
					<p class="lead fw-normal text-white-50 mb-0">업데이트와 개선 내용을 확인하세요!</p>
				</div>
			</div>
		</header>

		<section class="py-5 flex-grow-1">
			<div class="container px-4 px-lg-5">
				<div class="row justify-content-center">
					<div class="col-lg-8">
						<c:choose>
							<c:when test="${canWrite}">
								<form action="<c:url value='/patchNoteUpdateDo'/>" method="post">
									<c:if test="${not empty msg}">
										<input type="hidden" id="noticeModalMsg" value="<c:out value='${msg}'/>" />
									</c:if>

									<input type="hidden" name="noticeNo" value="${notice.noticeNo}">
									<input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

									<div class="mb-3">
										<label for="detailTitle" class="form-label">제목</label>
										<input class="form-control" id="detailTitle" name="noticeTitle" type="text" required value="<c:out value='${notice.noticeTitle}'/>">
									</div>
									<div class="mb-3">
										<label for="detailVersion" class="form-label">버전</label>
										<input class="form-control" id="detailVersion" name="noticeVersion" type="text" value="<c:out value='${notice.noticeVersion}'/>">
									</div>
									<div class="mb-3">
										<label for="detailContent" class="form-label">내용</label>
										<textarea class="form-control" id="detailContent" name="noticeContent" rows="8" required><c:out value="${notice.noticeContent}"/></textarea>
									</div>
									<p class="text-muted mb-4"><c:out value="${notice.createDate}"/></p>
									<div class="d-flex gap-2">
										<button type="submit" class="btn btn-outline-dark">저장</button>
										<button type="submit" id="patchNoteDeleteBtn" class="btn btn-outline-danger" formaction="<c:url value='/patchNoteDeleteDo'/>">삭제</button>
										<a class="btn btn-outline-dark" href="<c:url value='/patchNoteView'/>">목록으로</a>
									</div>
								</form>
							</c:when>
							<c:otherwise>
								<h2 class="fw-bolder mb-3"><c:out value="${notice.noticeTitle}"/></h2>
								<p class="text-muted mb-3">
									<c:out value="${notice.createDate}"/>
									<c:if test="${not empty notice.noticeVersion}">
										· <c:out value="${notice.noticeVersion}"/>
									</c:if>
								</p>
								<div class="mb-4">
									<div class="form-label d-block text-muted">내용</div>
									<p class="mb-0" style="white-space: pre-wrap;"><c:out value="${notice.noticeContent}"/></p>
								</div>
								<a class="btn btn-outline-dark" href="<c:url value='/patchNoteView'/>">목록으로</a>
							</c:otherwise>
						</c:choose>
					</div>
				</div>
			</div>
		</section>

		<jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
		<script src="${pageContext.request.contextPath}/js/scripts.js"></script>
	</body>
</html>
