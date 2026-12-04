package com.future.my.member.dao;

import org.apache.ibatis.annotations.Mapper;

import com.future.my.member.vo.MemberVO;
import com.future.my.member.vo.LoginAttemptVO;

@Mapper
public interface IMemberDAO {
	public int registMember(MemberVO member);
	public MemberVO loginMember(MemberVO member);
	public int insertLoginAttempt(LoginAttemptVO attempt);	// 로그인 시도 이력
	public int countRecentFail(String memId);	// 로그인 실패 횟수 카운트
}
