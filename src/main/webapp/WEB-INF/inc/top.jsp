<%--
/**
 * <pre>
 * 1. 프로젝트명 : moaLook
 * 2. 작성일 : 2025. 4. 11. 오전 11:45:51
 * 3. 작성자 : kmh
 * 4. 화면ID : 
 * 5. 화면명 : top
 * 6. 설명 : 각 페이지의 공통된 top
 * </pre>
 */
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Navigation-->
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container px-4 px-lg-5">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/">moaLook</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation"><span class="navbar-toggler-icon"></span></button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">소식</a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="#" data-ready-soon>공지사항</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/patchNoteView">패치노트</a></li>
                            </ul>
                        </li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath }/closetView">내 옷장</a></li>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/exploreView">둘러보기</a></li>
                        <li class="nav-item"><a class="nav-link" href="#" data-ready-soon>찜목록</a></li>
                        <!-- <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">Shop</a>
                            <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                                <li><a class="dropdown-item" href="#!">둘러보기</a></li>
                                <li><hr class="dropdown-divider" /></li>
                                <li><a class="dropdown-item" href="#!">찜 목록</a></li>
                            </ul>
                        </li> -->
                    </ul>
                    <c:if test="${sessionScope.login == null}">
                	    <form class="d-flex">
							<button type="button" class="btn btn-outline-dark" style="border: none;" onclick="location.href='${pageContext.request.contextPath}/registView'">로그인 / 회원가입</button>
                    	</form>
                    </c:if>
                    <c:if test="${sessionScope.login != null}">
                    	<form class="d-flex">
                    		<button type="button" class="btn" style="border: none;" data-ready-soon>${sessionScope.login.memName}님 환영합니다</button>
							<button type="button" class="btn btn-outline-dark" style="border: none;" onclick="location.href='<%=request.getContextPath()%>/logoutDo'">로그아웃</button>
                    	</form>
                    </c:if>
                </div>
            </div>
        </nav>
        <jsp:include page="/WEB-INF/inc/noticeModal.jsp"></jsp:include>