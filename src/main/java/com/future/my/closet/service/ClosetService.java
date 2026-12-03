package com.future.my.closet.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.closet.dao.IClosetDAO;
import com.future.my.closet.vo.ClosetSearchVO;
import com.future.my.closet.vo.ClosetVO;

@Service
public class ClosetService {
	
	@Autowired
	IClosetDAO dao;
	
	// 게시판 조회
	public List<ClosetVO> getClosetList(ClosetSearchVO searchVO){
		
		// 전체 건 수 조회
		int totalRowCount = dao.getTotalRowCount(searchVO);
		searchVO.setTotalRowCount(totalRowCount);
		searchVO.pageSetting();
		return dao.getClosetList(searchVO);
	}
	// 게시글 작성
	public void writeCloset(ClosetVO closet) throws Exception{
		int result = dao.writeCloset(closet);
		if(result == 0) {
			throw new Exception();
		}
	}
	// 게시글 상세보기
	public ClosetVO getCloset(int closetNo) throws Exception{
		ClosetVO result = dao.getCloset(closetNo);
		
		if(result == null) {
			throw new Exception();
		}
		return result;
	}
	// 게시글 삭제
	public void deleteCloset(ClosetVO closet) throws Exception {
		int result = dao.deleteCloset(closet);
		if (result == 0) {
			throw new Exception();
		}
	}
	// 게시글 조회수
	public void increaseHit(int closetNo) throws Exception{
		int result = dao.increaseHit(closetNo);
		if(result == 0) {
			throw new Exception();
		}
	}
	
}
