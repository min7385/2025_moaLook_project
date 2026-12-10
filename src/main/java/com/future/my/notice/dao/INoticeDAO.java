package com.future.my.notice.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.future.my.notice.vo.NoticeVO;

@Mapper
public interface INoticeDAO {
    
    public List<NoticeVO> getPatchNoteList();
    public int writePatchNote(NoticeVO notice);
}
