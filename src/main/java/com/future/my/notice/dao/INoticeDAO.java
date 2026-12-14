package com.future.my.notice.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.future.my.notice.vo.NoticeSearchVO;
import com.future.my.notice.vo.NoticeVO;

@Mapper
public interface INoticeDAO {
    
    public List<NoticeVO> getPatchNoteList(NoticeSearchVO searchVO);
    public int getTotalRowCount(NoticeSearchVO searchVO);
    public int writePatchNote(NoticeVO notice);
    public NoticeVO getPatchNote(int noticeNo);
    public int updatePatchNote(NoticeVO notice);
    public int deletePatchNote(int noticeNo);
}
