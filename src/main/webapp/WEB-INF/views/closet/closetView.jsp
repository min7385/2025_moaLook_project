<%--
/**
 * <pre>
 * 1. 프로젝트명 : moaLook
 * 2. 작성일 : 2025. 4. 15. 오후 5:33:09
 * 3. 작성자 : kmh
 * 4. 화면ID : 화면정의서 화면ID
 * 5. 화면명 : 내 옷장
 * 6. 설명 : 메뉴-'내 옷장'을 게시판 형식으로 구현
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
        <!-- Favicon-->
        <link rel="icon" type="image/x-icon" href="assets/favicon.ico" />
        <!-- Bootstrap icons-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.5.0/font/bootstrap-icons.css" rel="stylesheet" />
        <!-- Core theme CSS (includes Bootstrap)-->
        <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet" />
    </head>
    <body class="d-flex flex-column closet-list-page">
    	
    	<jsp:include page="/WEB-INF/inc/top.jsp"></jsp:include>
    	
        <!-- Header-->
        <header class="bg-dark closet-list-header">
            <div class="container px-4 px-lg-5">
                <div class="text-center text-white">
                    <h1 class="display-4 fw-bolder">내 옷장</h1>
                    <p class="lead fw-normal text-white-50 mb-0">기록한 스타일을 보고 '그때 그 느낌'을 다시 만나보세요!</p>
                </div>
            </div>
        </header>
        <!-- Section-->
        <section class="pb-5 closet-list-section">
            <div class="container px-4 px-lg-5 mt-4">
				<!-- 칩(계절·스타일) -->
				<div class="d-flex flex-wrap gap-2 mb-2">
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season">전체</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="봄">봄</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="여름">여름</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="가을">가을</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="겨울">겨울</a>
				</div>
				<div class="d-flex flex-wrap gap-2 mb-4">
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType">전체</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="1">캐주얼/비즈니스 캐주얼</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="2">댄디/미니멀</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="3">클래식</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="4">스트릿/빈티지</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="5">스포티</a>
				</div>

                <div class="row gx-4 gx-lg-5 gy-4 gy-lg-5 row-cols-2 row-cols-md-3 row-cols-xl-4 justify-content-center">
                    <!-- closetList의 데이터 수만큼 갤러리 카드를 반복하여 생성 -->
                    <c:forEach items="${closetList}" var="closet">
	                    <div class="col">
	                        <div class="card h-100 closet-card">
	                            <div class="closet-card-image">
									<c:if test="${not empty closet.closetImgPath}">
						                <img src="${pageContext.request.contextPath}/uploaded_images/${closet.closetImgPath}"
						                     alt="게시글 이미지">
						            </c:if>
						            <c:if test="${empty closet.closetImgPath}">
						                <img src="${pageContext.request.contextPath}/resources/img/default_closet_img.png"
						                     alt="기본 이미지">
						            </c:if>
					            </div>
	                            <div class="closet-card-bottom">
	                                <div class="closet-card-text">
	                                    <h5 class="fw-bolder closet-title-ellipsis" title="<c:out value='${closet.closetTitle}'/>"><c:out value="${closet.closetTitle}"/></h5>
	                                    <h6>${closet.styleTypeName}</h6>
	                                    <h6>${closet.createDate}</h6>
	                                </div>
	                                <a class="closet-card-arrow" href="<c:url value="/closetDetailView?closetNo=${closet.closetNo}"/>" aria-label="상세보기">
	                                	<i class="bi bi-arrow-right"></i>
	                                	<span>상세보기</span>
	                                </a>
	                            </div>
	                        </div>
	                    </div>
                    </c:forEach>
                </div>
            </div>
			<div class="closet-list-actions">
                <div class="container px-4 px-lg-5">
                    <div class="col-12 text-end">
                	    <button class="btn btn-primary btn-xl" type="button" onclick="location.href='${pageContext.request.contextPath}/closetWriteView'">글작성</button>
                    </div>
                </div>
			<!-- 페이지네이션 UI 시작 -->
	        <div class="pagination-container">
	            <nav aria-label="Page navigation">
	                <ul class="pagination justify-content-center">
	                    <!-- 이전 페이지 그룹 (예: << 버튼) -->
	                    <c:if test="${searchVO.firstPage > 1}">
	                        <li class="page-item">
	                            <a class="page-link" href="<c:url value="/closetView">
	                                <c:param name="curPage" value="${searchVO.firstPage - 1}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
	                                <c:param name="searchType" value="${searchVO.searchType}"/>
	                                <c:param name="searchWord" value="${searchVO.searchWord}"/>
	                                <c:param name="searchCategory" value="${searchVO.searchCategory}"/>
									<c:forEach var="s" items="${searchVO.season}">
										<c:param name="season" value="${s}"/>
									</c:forEach>
									<c:forEach var="st" items="${searchVO.styleType}">
										<c:param name="styleType" value="${st}"/>
									</c:forEach>
	                            </c:url>" aria-label="Previous">
	                                <span aria-hidden="true">&laquo;</span>
	                            </a>
	                        </li>
	                    </c:if>
	
	                    <!-- 페이지 번호들 (1, 2, 3, ...) -->
	                    <c:forEach begin="${searchVO.firstPage}" end="${searchVO.lastPage}" var="i">
	                        <li class="page-item <c:if test="${i eq searchVO.curPage}">active</c:if>">
	                            <a class="page-link" href="<c:url value="/closetView">
	                                <c:param name="curPage" value="${i}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
	                                <c:param name="searchType" value="${searchVO.searchType}"/>
	                                <c:param name="searchWord" value="${searchVO.searchWord}"/>
	                                <c:param name="searchCategory" value="${searchVO.searchCategory}"/>
									<c:forEach var="s" items="${searchVO.season}">
										<c:param name="season" value="${s}"/>
									</c:forEach>
									<c:forEach var="st" items="${searchVO.styleType}">
										<c:param name="styleType" value="${st}"/>
									</c:forEach>
	                            </c:url>">${i}</a>
	                        </li>
	                    </c:forEach>
	
	                    <!-- 다음 페이지 그룹 (예: >> 버튼) -->
	                    <c:if test="${searchVO.lastPage < searchVO.totalPageCount}">
	                        <li class="page-item">
	                            <a class="page-link" href="<c:url value="/closetView">
	                                <c:param name="curPage" value="${searchVO.lastPage + 1}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
	                                <c:param name="searchType" value="${searchVO.searchType}"/>
	                                <c:param name="searchWord" value="${searchVO.searchWord}"/>
	                                <c:param name="searchCategory" value="${searchVO.searchCategory}"/>
									<c:forEach var="s" items="${searchVO.season}">
										<c:param name="season" value="${s}"/>
									</c:forEach>
									<c:forEach var="st" items="${searchVO.styleType}">
										<c:param name="styleType" value="${st}"/>
									</c:forEach>
	                            </c:url>" aria-label="Next">
	                                <span aria-hidden="true">&raquo;</span>
	                            </a>
	                        </li>
	                    </c:if>
	                </ul>
	            </nav>
	        </div>
	        <!-- 페이지네이션 UI 끝 -->
			</div>
        </section>
        
        <jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>
     
        <!-- Bootstrap core JS-->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
        <!-- Core theme JS-->
        <script src="js/scripts.js"></script>
        <script>
        	const contextPath = "${pageContext.request.contextPath}";
        </script>
        <script src="${pageContext.request.contextPath}/resources/js/closetView.js"></script>
    </body>
    <style>
	/* 제목(title)을 한 줄로 제한하고 넘칠 경우 ...으로 표시 */
	.closet-title-ellipsis {
	    white-space: nowrap;
	    overflow: hidden;
	    text-overflow: ellipsis;
	    max-width: 100%;
	}
	.closet-list-page {
	    min-height: calc(100vh + 8rem);
	}
	.closet-list-section {
	    display: flex;
	    flex-direction: column;
	    flex: 1 0 auto;
	}
	.closet-list-actions {
	    margin-top: auto;
	    padding-top: 3rem;
	}
	.closet-list-header {
	    padding-top: 2rem;
	    padding-bottom: 2rem;
	}
	.closet-list-header .container {
	    margin-top: 2rem;
	    margin-bottom: 2rem;
	}
	.closet-card {
	    position: relative;
	    padding: 1rem;
	}
	.closet-card-image img {
	    width: 100%;
	    height: 220px;
	    object-fit: contain;
	    display: block;
	}
	.closet-card-bottom {
	    display: flex;
	    align-items: flex-end;
	    justify-content: space-between;
	    gap: 0.75rem;
	    margin-top: auto;
	    padding-top: 1rem;
	}
	.closet-card-text {
	    min-width: 0;
	    text-align: left;
	}
	.closet-card-text h5,
	.closet-card-text h6 {
	    margin-bottom: 0.15rem;
	}
	.closet-card-arrow {
		position: relative;
		align-self: center;
		flex: 0 0 auto;
		color: #212529;
		font-size: 1.5rem;
		line-height: 1;
		text-decoration: none;
	}
	.closet-card-arrow:hover {
	    color: #212529;
	}
	.closet-card-arrow:hover i {
	    display: inline-block;
	    animation: closet-arrow-point 0.7s ease-in-out infinite;
	}
	.closet-card:hover {
		z-index: 5;
	}
	.closet-card-arrow span {
		display: none;
		position: absolute;
		right: 0;
		bottom: calc(100% + 0.35rem);
		z-index: 20;
		padding: 0.2rem 0.45rem;
		background: #fff;
		border: 1px solid rgba(0, 0, 0, 0.2);
		border-radius: 0.25rem;
		box-shadow: 0 0.25rem 0.5rem rgba(0, 0, 0, 0.15);
		color: #212529;
		font-size: 0.8rem;
		line-height: 1.2;
		white-space: nowrap;
	}
	.closet-card-arrow:hover span {
		display: block;
	}
	@keyframes closet-arrow-point {
	    0%, 100% { transform: translateX(0); }
	    50% { transform: translateX(7px); }
	}
	</style>
</html>
