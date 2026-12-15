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

		// 작성된 글 번호로 계절 저장
		saveSeasons(closet);
	}

	// 게시글 상세보기
	public ClosetVO getCloset(int closetNo) throws Exception{
		ClosetVO result = dao.getCloset(closetNo);
		
		if(result == null) {
			throw new Exception();
		}
		// 상세 조회 후, 그 글의 계절 목록을 붙이기
		result.setSeasonList(dao.selectClosetSeason(closetNo));
		return result;
	}

	// 게시글 수정
	public void updateCloset(ClosetVO closet) throws Exception {
		int result = dao.updateCloset(closet);
		if (result == 0) {
			throw new Exception();
		}
		// 수정된 글의 계절을 재저장
		saveSeasons(closet);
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

	// 시즌 목록 저장
	private void saveSeasons(ClosetVO closet) {
		dao.deleteClosetSeason(closet.getClosetNo());
		if (closet.getSeasonList() == null) {
			return;
		}
		for (int i = 0; i < closet.getSeasonList().size(); i++) {
			dao.insertClosetSeason(closet.getClosetNo(), closet.getSeasonList().get(i));
		}
	}

	/** @return 토글 후 좋아요 여부 (true=좋아요) */
	public boolean toggleClosetLike(int closetNo, String memId) throws Exception {
		ClosetVO closet = dao.getCloset(closetNo);
		if (closet == null) {
			throw new Exception();
		}
		if (memId.equals(closet.getMemId())) {
			throw new Exception("own");
		}
		if (!"Y".equals(closet.getPublicYn())) {
			throw new Exception("private");
		}
		if (dao.countClosetLike(closetNo, memId) > 0) {
			dao.deleteClosetLike(closetNo, memId);
			return false;
		}
		dao.insertClosetLike(closetNo, memId);
		return true;
	}

	public int getLikeCount(int closetNo) {
		return dao.countClosetLikeTotal(closetNo);
	}
	
}
