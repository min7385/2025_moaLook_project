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
			<div class="row justify-content-center">
				<div class="col-lg-8">
					<form action="<c:url value='/patchNoteWriteDo' />" method="post">
						<div class="mb-3">
							<label for="noticeTitle" class="form-label">제목</label>
							<input class="form-control" id="noticeTitle" name="noticeTitle" type="text" required>
						</div>
						<div class="mb-3">
							<label for="noticeVersion" class="form-label">버전</label>
							<input class="form-control" id="noticeVersion" name="noticeVersion" type="text">
						</div>
						<div class="mb-3">
							<label for="noticeContent" class="form-label">내용</label>
							<textarea class="form-control" id="noticeContent" name="noticeContent" rows="8" required></textarea>
						</div>
						<button class="btn btn-dark" type="submit">등록</button>
					</form>
				</div>
			</div>
		</div>
	</section>

	<jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
	<script src="${pageContext.request.contextPath}/js/scripts.js"></script>
</body>
</html>