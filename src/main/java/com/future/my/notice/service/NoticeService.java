package com.future.my.notice.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.notice.vo.NoticeSearchVO;
import com.future.my.notice.vo.NoticeVO;
import com.future.my.notice.dao.INoticeDAO;

@Service
public class NoticeService {
    
    @Autowired
    INoticeDAO dao;

    // 패치노트 목록
    public List<NoticeVO> getPatchNoteList(NoticeSearchVO searchVO) {
        int totalRowCount = dao.getTotalRowCount(searchVO);
        searchVO.setTotalRowCount(totalRowCount);
        searchVO.pageSetting();
        return dao.getPatchNoteList(searchVO);
    }

    public void writePatchNote(NoticeVO notice) throws Exception {
        int result = dao.writePatchNote(notice);
        if (result == 0) {
            throw new Exception();
        }
    }

    public NoticeVO getPatchNote(int noticeNo) throws Exception {
        NoticeVO result = dao.getPatchNote(noticeNo);
        if (result == null) {
            throw new Exception();
        }
        return result;
    }

    public void updatePatchNote(NoticeVO notice) throws Exception {
        int result = dao.updatePatchNote(notice);
        if (result == 0) {
            throw new Exception();
        }
    }

    public void deletePatchNote(int noticeNo) throws Exception {
        int result = dao.deletePatchNote(noticeNo);
        if (result == 0) {
            throw new Exception();
        }
    }
}
