package com.future.my.visit.web;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import com.future.my.member.vo.MemberVO;
import com.future.my.visit.service.DailyVisitService;

/**
 * 로그인한 회원(mem_id) 기준 하루 1회 방문자 수를 기록하고, 오늘 방문자 수를 request에 담는다.
 */
public class VisitInterceptor extends HandlerInterceptorAdapter {

	@Autowired
	DailyVisitService dailyVisitService;

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
		HttpSession session = request.getSession(false);
		if (session != null) {
			MemberVO login = (MemberVO) session.getAttribute("login");
			if (login != null && login.getMemId() != null && login.getMemId().length() > 0) {
				dailyVisitService.recordVisit(login.getMemId());
			}
		}
		request.setAttribute("todayVisitCount", Integer.valueOf(dailyVisitService.getTodayCount()));
		return true;
	}
}
