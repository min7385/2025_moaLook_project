package com.future.my.closet.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.future.my.closet.vo.ClosetSearchVO;
import com.future.my.closet.vo.ClosetVO;

@Mapper
public interface IClosetDAO {
	
	public int getTotalRowCount(ClosetSearchVO searchVO);			// 전체 건 수 조회
	public List<ClosetVO> getClosetList(ClosetSearchVO searchVO);	// 게시판 조회
	public int writeCloset(ClosetVO closet);						// 게시글 작성
	public ClosetVO getCloset(int closetNo);						// 게시글 상세보기
	public int increaseHit(int closetNo);							// 게시글 조회수
	
	public int updateCloset(ClosetVO closet);						// 게시글 수정
	public int deleteCloset(ClosetVO closet);						// 게시글 삭제
	
	public int insertClosetSeason(@Param("closetNo") int closetNo, @Param("season") String season);	// 게시글의 계절 1건 저장
	public int deleteClosetSeason(int closetNo);					// 게시글의 계절 전체 삭제
	public List<String> selectClosetSeason(int closetNo);			// 게시글의 계절 목록 조회

	public int countClosetLike(@Param("closetNo") int closetNo, @Param("memId") String memId);
	public int countClosetLikeTotal(@Param("closetNo") int closetNo);
	public int insertClosetLike(@Param("closetNo") int closetNo, @Param("memId") String memId);
	public int deleteClosetLike(@Param("closetNo") int closetNo, @Param("memId") String memId);
	
}
