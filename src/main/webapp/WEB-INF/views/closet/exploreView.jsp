<%--
/**
 * <pre>
 * 1. 프로젝트명 : moaLook
 * 2. 작성일 : 2026. 12. 14.
 * 3. 작성자 : kmh
 * 4. 화면ID : 화면정의서 화면ID
 * 5. 화면명 : 둘러보기
 * 6. 설명 : 공개된 옷장 글을 계절·스타일 칩과 페이지네이션으로 조회
 * </pre>
 */
--%>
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
    <body class="d-flex flex-column closet-list-page">

    	<jsp:include page="/WEB-INF/inc/top.jsp"></jsp:include>

        <header class="bg-dark page-header">
            <div class="container px-4 px-lg-5">
                <div class="text-center text-white">
                    <h1 class="display-4 fw-bolder">둘러보기</h1>
                    <p class="lead fw-normal text-white-50 mb-0">다른 사람의 공개 스타일을 둘러보세요!</p>
                </div>
            </div>
        </header>
        <section class="pb-5 closet-list-section">
            <div class="container px-4 px-lg-5 mt-4">
				<div class="d-flex flex-wrap gap-2 mb-2">
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season">전체</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="봄">봄</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="여름">여름</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="가을">가을</a>
					<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="season" data-value="겨울">겨울</a>
				</div>
				<div class="d-flex flex-wrap align-items-center gap-2 mb-2">
					<div class="d-flex flex-wrap gap-2 flex-grow-1">
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType">전체</a>
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="1">캐주얼/비즈니스 캐주얼</a>
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="2">댄디/미니멀</a>
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="3">클래식</a>
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="4">스트릿/빈티지</a>
						<a class="btn btn-sm rounded-pill btn-outline-dark" href="#" data-group="styleType" data-value="5">스포티</a>
					</div>
					<select id="exploreSortType" class="form-select form-select-sm explore-sort-select" aria-label="정렬">
						<option value="latest" <c:if test="${searchVO.sortType == 'latest' || empty searchVO.sortType}">selected</c:if>>최신순</option>
						<option value="oldest" <c:if test="${searchVO.sortType == 'oldest'}">selected</c:if>>오래된순</option>
						<option value="like" <c:if test="${searchVO.sortType == 'like'}">selected</c:if>>좋아요 많은 순</option>
					</select>
				</div>
				<div class="d-flex flex-wrap gap-2 mb-4">
					<c:choose>
						<c:when test="${searchVO.likedOnly == 'Y'}">
							<a class="btn btn-sm rounded-pill btn-dark" id="likedOnlyChip"
							   href="<c:url value='/exploreView'>
									<c:param name='curPage' value='1'/>
									<c:param name='rowSizePerPage' value='${searchVO.rowSizePerPage}'/>
									<c:param name='sortType' value='${searchVO.sortType}'/>
									<c:forEach var='s' items='${searchVO.season}'><c:param name='season' value='${s}'/></c:forEach>
									<c:forEach var='st' items='${searchVO.styleType}'><c:param name='styleType' value='${st}'/></c:forEach>
								</c:url>">
								<i class="bi bi-heart-fill"></i> 좋아요만
							</a>
						</c:when>
						<c:when test="${loggedIn}">
							<a class="btn btn-sm rounded-pill btn-outline-dark" id="likedOnlyChip"
							   href="<c:url value='/exploreView'>
									<c:param name='curPage' value='1'/>
									<c:param name='rowSizePerPage' value='${searchVO.rowSizePerPage}'/>
									<c:param name='sortType' value='${searchVO.sortType}'/>
									<c:param name='likedOnly' value='Y'/>
									<c:forEach var='s' items='${searchVO.season}'><c:param name='season' value='${s}'/></c:forEach>
									<c:forEach var='st' items='${searchVO.styleType}'><c:param name='styleType' value='${st}'/></c:forEach>
								</c:url>">
								<i class="bi bi-heart"></i> 좋아요만
							</a>
						</c:when>
						<c:otherwise>
							<a class="btn btn-sm rounded-pill btn-outline-dark" id="likedOnlyChip"
							   href="<c:url value='/registView'/>">
								<i class="bi bi-heart"></i> 좋아요만
							</a>
						</c:otherwise>
					</c:choose>
				</div>

				<c:if test="${empty closetList}">
					<p class="text-center text-muted mb-0">
						<c:choose>
							<c:when test="${searchVO.likedOnly == 'Y'}">좋아요한 스타일이 없습니다.</c:when>
							<c:otherwise>공개된 스타일이 없습니다.</c:otherwise>
						</c:choose>
					</p>
				</c:if>
                <div class="row gx-4 gx-lg-5 gy-4 gy-lg-5 row-cols-2 row-cols-md-3 row-cols-xl-4 justify-content-center">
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
	                                <button type="button"
	                                        class="closet-like-btn <c:if test="${closet.likedYn == 'Y'}">is-liked</c:if>"
	                                        data-closet-no="${closet.closetNo}"
	                                        aria-label="좋아요"
	                                        aria-pressed="<c:choose><c:when test="${closet.likedYn == 'Y'}">true</c:when><c:otherwise>false</c:otherwise></c:choose>">
	                                    <i class="bi <c:choose><c:when test="${closet.likedYn == 'Y'}">bi-heart-fill</c:when><c:otherwise>bi-heart</c:otherwise></c:choose>"></i>
	                                    <span class="closet-like-cnt"><c:out value="${empty closet.likeCnt ? 0 : closet.likeCnt}"/></span>
	                                </button>
	                                <div class="closet-card-text">
	                                    <h5 class="fw-bolder closet-title-ellipsis" title="<c:out value='${closet.closetTitle}'/>"><c:out value="${closet.closetTitle}"/></h5>
	                                    <h6>${closet.styleTypeName}</h6>
	                                    <h6><c:out value="${closet.memName}"/> · ${closet.createDate}</h6>
	                                </div>
	                                <a class="closet-card-arrow" href="<c:url value="/closetDetailView"><c:param name="closetNo" value="${closet.closetNo}"/><c:param name="from" value="explore"/></c:url>" aria-label="상세보기">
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
	        <div class="pagination-container">
	            <nav aria-label="Page navigation">
	                <ul class="pagination justify-content-center">
	                    <c:if test="${searchVO.firstPage > 1}">
	                        <li class="page-item">
	                            <a class="page-link" href="<c:url value="/exploreView">
	                                <c:param name="curPage" value="${searchVO.firstPage - 1}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
									<c:param name="sortType" value="${searchVO.sortType}"/>
									<c:if test="${searchVO.likedOnly == 'Y'}"><c:param name="likedOnly" value="Y"/></c:if>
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
	                    <c:forEach begin="${searchVO.firstPage}" end="${searchVO.lastPage}" var="i">
	                        <li class="page-item <c:if test="${i eq searchVO.curPage}">active</c:if>">
	                            <a class="page-link" href="<c:url value="/exploreView">
	                                <c:param name="curPage" value="${i}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
									<c:param name="sortType" value="${searchVO.sortType}"/>
									<c:if test="${searchVO.likedOnly == 'Y'}"><c:param name="likedOnly" value="Y"/></c:if>
									<c:forEach var="s" items="${searchVO.season}">
										<c:param name="season" value="${s}"/>
									</c:forEach>
									<c:forEach var="st" items="${searchVO.styleType}">
										<c:param name="styleType" value="${st}"/>
									</c:forEach>
	                            </c:url>">${i}</a>
	                        </li>
	                    </c:forEach>
	                    <c:if test="${searchVO.lastPage < searchVO.totalPageCount}">
	                        <li class="page-item">
	                            <a class="page-link" href="<c:url value="/exploreView">
	                                <c:param name="curPage" value="${searchVO.lastPage + 1}"/>
	                                <c:param name="rowSizePerPage" value="${searchVO.rowSizePerPage}"/>
									<c:param name="sortType" value="${searchVO.sortType}"/>
									<c:if test="${searchVO.likedOnly == 'Y'}"><c:param name="likedOnly" value="Y"/></c:if>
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
			</div>
        </section>

        <jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/scripts.js"></script>
        <script>
        	const contextPath = "${pageContext.request.contextPath}";
        	const closetListPath = "/exploreView";
        	const loginUrl = contextPath + "/registView";
        </script>
        <script src="${pageContext.request.contextPath}/resources/js/closetView.js?v=20261215c"></script>
        <script src="${pageContext.request.contextPath}/resources/js/exploreLike.js?v=20261215c"></script>
        <script src="${pageContext.request.contextPath}/resources/js/exploreSort.js?v=20261215c"></script>
    </body>
    <style>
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
	    position: relative;
	    display: flex;
	    align-items: flex-end;
	    justify-content: space-between;
	    gap: 0.75rem;
	    margin-top: auto;
	    padding-top: 1.75rem;
	}
	.explore-sort-select {
	    width: auto;
	    min-width: 9rem;
	    flex: 0 0 auto;
	}
	.closet-like-btn {
	    position: absolute;
	    top: 0.35rem;
	    right: 0;
	    z-index: 2;
	    border: 0;
	    background: transparent;
	    padding: 0.15rem;
	    line-height: 1;
	    color: #adb5bd;
	    cursor: pointer;
	    display: inline-flex;
	    align-items: center;
	    gap: 0.2rem;
	}
	.closet-like-btn i {
	    font-size: 1.25rem;
	}
	.closet-like-cnt {
	    font-size: 0.75rem;
	    min-width: 0.75rem;
	}
	.closet-like-btn.is-liked,
	.closet-like-btn.is-liked:hover {
	    color: #dc3545;
	}
	.closet-like-btn:hover {
	    color: #dc3545;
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
