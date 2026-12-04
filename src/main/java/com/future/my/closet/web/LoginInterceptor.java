package com.future.my.closet.web;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import com.future.my.member.vo.MemberVO;

public class LoginInterceptor extends HandlerInterceptorAdapter {

	// 2026.12.4 로그인하지 않은 옷장 요청은 컨트롤러 전에 로그인 화면으로 이동
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
		String path = request.getRequestURI();
		String contextPath = request.getContextPath();
		if (contextPath != null && contextPath.length() > 0 && path.startsWith(contextPath)) {
			path = path.substring(contextPath.length());
		}
		if (!path.startsWith("/closet")) {
			return true;
		}

		HttpSession session = request.getSession();
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null) {
			response.sendRedirect(contextPath + "/registView");
			return false;
		}
		return true;
	}
}
