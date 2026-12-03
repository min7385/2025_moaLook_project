package com.future.my.member.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.member.dao.IMemberDAO;
import com.future.my.member.vo.MemberVO;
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
		if (result == null || !PasswordUtil.matches(member.getMemPw(), result.getMemPw())) {
			throw new Exception();
		}
		System.out.println(result);
		
		if(result == null) {
			throw new Exception();
		}
		
		return result;
	}
}
