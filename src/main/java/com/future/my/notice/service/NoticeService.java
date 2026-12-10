package com.future.my.notice.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.notice.vo.NoticeVO;
import com.future.my.notice.dao.INoticeDAO;

@Service
public class NoticeService {
    
    @Autowired
    INoticeDAO dao;

    // 패치노트 목록
    public List<NoticeVO> getPatchNoteList() {
        return dao.getPatchNoteList();
    }

    public void writePatchNote(NoticeVO notice) throws Exception {
        int result = dao.writePatchNote(notice);
        if (result == 0) {
            throw new Exception();
        }
    }
}
