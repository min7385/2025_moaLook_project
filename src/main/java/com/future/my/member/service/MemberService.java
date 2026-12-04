package com.future.my.member.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.member.dao.IMemberDAO;
import com.future.my.member.vo.MemberVO;
import com.future.my.member.vo.LoginAttemptVO;
import com.future.my.member.PasswordUtil;

@Service
public class MemberService {
	@Autowired
	IMemberDAO dao;
	
	public void registMember(MemberVO member) throws Exception {
		member.setMemPw(PasswordUtil.hash(member.getMemPw()));
		int result = dao.registMember(member);
		
		if(result == 0) {
			throw new Exception();
		}
	}
	
	public MemberVO loginMember(MemberVO member) throws Exception{
		
		MemberVO result = dao.loginMember(member);
		if (result == null) {
			throw new Exception("id");
		}

		// 2026.12.4 로그인 실패 제한
		int failCnt = dao.countRecentFail(result.getMemId());
		if (failCnt >= 5) {
			throw new Exception("lock");
		} 
		
		LoginAttemptVO attempt = new LoginAttemptVO();
		attempt.setMemId(result.getMemId());
		if (!PasswordUtil.matches(member.getMemPw(), result.getMemPw())) {
			attempt.setSuccessYn("N");
			dao.insertLoginAttempt(attempt);
			if (failCnt + 1 >= 5) {
				throw new Exception("lock");
			}
			throw new Exception("pw");
		}

		attempt.setSuccessYn("Y");
    	dao.insertLoginAttempt(attempt);
		System.out.println(result);
		
		return result;
	}
}
