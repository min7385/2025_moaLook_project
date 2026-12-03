package com.future.my.closet.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.future.my.closet.vo.ClosetSearchVO;
import com.future.my.closet.vo.ClosetVO;

@Mapper
public interface IClosetDAO {
	
	// 전체 건 수 조회
	public int getTotalRowCount(ClosetSearchVO searchVO);
	// 게시판 조회
	public List<ClosetVO> getClosetList(ClosetSearchVO searchVO);
	// 게시글 작성
	public int writeCloset(ClosetVO closet);
	// 게시글 상세보기
	public ClosetVO getCloset(int closetNo);
	// 게시글 조회수
	public int increaseHit(int closetNo);
	// 게시글 삭제
	public int deleteCloset(ClosetVO closet);
	
}
