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

        <header class="bg-dark page-header">
            <div class="container px-4 px-lg-5">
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
                        <div class="card closet-detail-image">
                            <c:if test="${not empty closet.closetImgPath}">
                                <img src="${pageContext.request.contextPath}/uploaded_images/${closet.closetImgPath}"
                                     class="rounded" alt="옷 이미지">
                            </c:if>
                            <c:if test="${empty closet.closetImgPath}">
                                <img src="${pageContext.request.contextPath}/resources/img/default_closet_img.png"
                                     class="rounded" alt="기본 이미지">
                            </c:if>
                        </div>
                    </div>
                    <div class="col-lg-7">
                        <c:choose>
                            <c:when test="${sessionScope.login.memId eq closet.memId}">
                                <form action="<c:url value='/closetUpdateDo'/>" method="post" enctype="multipart/form-data">
                                    <!-- 변경사항 저장 msg -->
                                    <c:if test="${not empty msg}">
                                        <input type="hidden" id="noticeModalMsg" value="<c:out value='${msg}'/>" />
                                    </c:if>

                                    <input type="hidden" name="closetNo" value="${closet.closetNo}">
                                    <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}'/>">

                                    <!-- 제목 및 내용 -->
                                    <div class="mb-3">
                                        <label for="detailTitle" class="form-label">제목</label>
                                        <input class="form-control" id="detailTitle" name="closetTitle" type="text" required value="<c:out value='${closet.closetTitle}'/>">
                                    </div>
                                    <div class="mb-3">
                                        <label for="detailContent" class="form-label">내용</label>
                                        <textarea class="form-control" id="detailContent" name="closetContent" rows="5"><c:out value="${closet.closetContent}"/></textarea>
                                    </div>
                                    
                                    <!-- 이미지 첨부 -->
                                    <div class="mb-3">
                                        <label for="detailImg" class="form-label">이미지</label>
                                        <div class="input-group">
                                            <button type="button" class="btn btn-outline-secondary" onclick="document.getElementById('detailImg').click()">파일 선택</button>
                                            <input type="text" class="form-control" id="detailImgName" readonly value="${closet.closetImgPath}" placeholder="선택된 파일 없음">
                                        </div>
                                        <input class="d-none" type="file" id="detailImg" name="closetImg" accept="image/*" onchange="if (this.files.length > 0) { document.getElementById('detailImgName').value = this.files[0].name; }">
                                    </div>

                                    <!-- 계절 chkBox -->
                                    <div class="mb-3">
                                        <label class="form-label d-block">계절</label>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="checkbox" name="seasons" id="detailSeasonSpring" value="봄" <c:if test="${closet.seasonList.contains('봄')}">checked</c:if>>
                                            <label class="form-check-label" for="detailSeasonSpring">봄</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="checkbox" name="seasons" id="detailSeasonSummer" value="여름" <c:if test="${closet.seasonList.contains('여름')}">checked</c:if>>
                                            <label class="form-check-label" for="detailSeasonSummer">여름</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="checkbox" name="seasons" id="detailSeasonFall" value="가을" <c:if test="${closet.seasonList.contains('가을')}">checked</c:if>>
                                            <label class="form-check-label" for="detailSeasonFall">가을</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="checkbox" name="seasons" id="detailSeasonWinter" value="겨울" <c:if test="${closet.seasonList.contains('겨울')}">checked</c:if>>
                                            <label class="form-check-label" for="detailSeasonWinter">겨울</label>
                                        </div>
                                    </div>

                                    <!-- 스타일 type radio -->
                                    <div class="mb-3">
                                        <label class="form-label d-block">스타일</label>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="styleType" id="detailStyle1" value="1" <c:if test="${closet.styleType == 1}">checked</c:if>>
                                            <label class="form-check-label" for="detailStyle1">캐주얼/비즈니스 캐주얼</label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="styleType" id="detailStyle2" value="2" <c:if test="${closet.styleType == 2}">checked</c:if>>
                                            <label class="form-check-label" for="detailStyle2">댄디/미니멀</label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="styleType" id="detailStyle3" value="3" <c:if test="${closet.styleType == 3}">checked</c:if>>
                                            <label class="form-check-label" for="detailStyle3">클래식</label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="styleType" id="detailStyle4" value="4" <c:if test="${closet.styleType == 4}">checked</c:if>>
                                            <label class="form-check-label" for="detailStyle4">스트릿/빈티지</label>
                                        </div>
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="styleType" id="detailStyle5" value="5" <c:if test="${closet.styleType == 5}">checked</c:if>>
                                            <label class="form-check-label" for="detailStyle5">스포티</label>
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label d-block">공개 설정</label>
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="publicYn" id="detailPublicYn" value="Y" <c:if test="${closet.publicYn == 'Y'}">checked</c:if>>
                                            <label class="form-check-label" for="detailPublicYn">공개</label>
                                        </div>
                                        <div class="form-text">체크 해제 시 본인만 볼 수 있습니다.</div>
                                    </div>
                                    <div class="d-flex gap-2">
                                        <button type="submit" class="btn btn-outline-dark">저장</button>
                                        <button type="submit" id="closetDeleteBtn" class="btn btn-outline-danger" formaction="<c:url value='/closetDeleteDo'/>">삭제</button>
                                        <a class="btn btn-outline-dark" href="<c:url value='/closetView'/>">목록으로</a>
                                    </div>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <h2 class="fw-bolder mb-3"><c:out value="${closet.closetTitle}"/></h2>
                                <p class="text-muted mb-3"><c:out value="${closet.memName}"/> · <c:out value="${closet.createDate}"/></p>
                                <div class="mb-4">
                                    <div class="form-label d-block text-muted">내용</div>
                                    <p class="mb-0" style="white-space: pre-wrap;"><c:out value="${closet.closetContent}"/></p>
                                </div>
                                <p class="mb-3">
                                    <c:forEach var="s" items="${closet.seasonList}" varStatus="st">${s}<c:if test="${!st.last}">, </c:if></c:forEach>
                                </p>
                                <p class="mb-3"><span class="badge bg-secondary">${closet.styleTypeName}</span></p>
                                <c:choose>
                                    <c:when test="${fromExplore}">
                                        <a class="btn btn-outline-dark" href="<c:url value='/exploreView'/>">목록으로</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="btn btn-outline-dark" href="<c:url value='/closetView'/>">목록으로</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:otherwise>
                        </c:choose>
                        <!-- <p class="text-muted mb-4">${closet.memName} · ${closet.createDate}</p> -->      
                    </div>
                </div>
            </div>
        </section>

        <jsp:include page="/WEB-INF/inc/footer.jsp"></jsp:include>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="js/scripts.js"></script>
        <style>
            .closet-detail-image {
                height: 640px;
                overflow: hidden;
            }
            .closet-detail-image img {
                width: 100%;
                height: 100%;
                object-fit: contain;
            }
        </style>
    </body>
</html>
