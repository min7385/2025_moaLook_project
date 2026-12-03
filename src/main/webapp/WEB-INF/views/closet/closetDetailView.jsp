<%--
/**
 * <pre>
 * 1. 프로젝트명 : moaLook
 * 2. 작성일 : 2026. 12. 3.
 * 3. 작성자 : kmh
 * 4. 화면ID : 화면정의서 화면ID
 * 5. 화면명 : 내 옷장 상세
 * 6. 설명 : 내 옷장 목록에서 상세보기로 접근
 * </pre>
 */
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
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

        <header class="bg-dark py-5">
            <div class="container px-4 px-lg-5 my-5">
                <div class="text-center text-white">
                    <h1 class="display-4 fw-bolder">내 옷장</h1>
                    <p class="lead fw-normal text-white-50 mb-0">기록한 스타일을 보고 '그때 그 느낌'을 다시 만나보세요!</p>
                </div>
            </div>
        </header>

        <section class="py-5 flex-grow-1">
            <div class="container px-4 px-lg-5">
                <div class="row gx-5 align-items-start">
                    <div class="col-lg-5 mb-4">
                        <c:if test="${not empty closet.closetImgPath}">
                            <img src="${pageContext.request.contextPath}/uploaded_images/${closet.closetImgPath}"
                                 class="img-fluid rounded" alt="옷 이미지"
                                 style="width: 100%; max-height: 640px; object-fit: contain;">
                        </c:if>
                        <c:if test="${empty closet.closetImgPath}">
                            <img src="${pageContext.request.contextPath}/resources/img/default_closet_img.png"
                                 class="img-fluid rounded" alt="기본 이미지"
                                 style="width: 100%; max-height: 640px; object-fit: cover;">
                        </c:if>
                    </div>
                    <div class="col-lg-7">
                        <h2 class="fw-bolder mb-3">${closet.closetTitle}</h2>
                        <p class="mb-3">
                            <span class="badge bg-secondary">${closet.styleTypeName}</span>
                        </p>

                        <%-- 계절 컬럼 연결 전 초안. 여러 개 선택이라 checkbox --%>
                        <div class="mb-3">
                            <div class="form-label d-block text-muted">계절</div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="checkbox" name="season" id="seasonSpring" value="봄">
                                <label class="form-check-label" for="seasonSpring">봄</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="checkbox" name="season" id="seasonSummer" value="여름">
                                <label class="form-check-label" for="seasonSummer">여름</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="checkbox" name="season" id="seasonFall" value="가을">
                                <label class="form-check-label" for="seasonFall">가을</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="checkbox" name="season" id="seasonWinter" value="겨울">
                                <label class="form-check-label" for="seasonWinter">겨울</label>
                            </div>
                        </div>

                        <p class="text-muted mb-4">${closet.memName} · ${closet.createDate}</p>

                        <div class="mb-4">
                            <div class="form-label d-block text-muted">내용</div>
                            <p class="mb-0" style="white-space: pre-wrap;">${closet.closetContent}</p>
                        </div>

                        <a class="btn btn-outline-dark" href="<c:url value="/closetView"/>">목록으로</a>
                        <c:if test="${sessionScope.login.memId eq closet.memId}">
                        <form action="<c:url value='/closetDeleteDo'/>" method="post" class="d-inline">
                            <input type="hidden" name="closetNo" value="${closet.closetNo}">
                            <button type="submit" class="btn btn-outline-danger ms-2">삭제</button>
                        </form>
                    </c:if>
                    </div>
                </div>
            </div>
        </section>

        <jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/scripts.js"></script>
    </body>
</html>
