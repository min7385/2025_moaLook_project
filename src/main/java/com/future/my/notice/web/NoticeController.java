package com.future.my.notice.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.future.my.notice.service.NoticeService;
import com.future.my.notice.vo.NoticeVO;

@Controller
public class NoticeController {

	@Autowired
	NoticeService noticeService;

	@RequestMapping("/patchNoteView")
	public String patchNoteView(Model model) {
		List<NoticeVO> patchNoteList = noticeService.getPatchNoteList();
		model.addAttribute("patchNoteList", patchNoteList);
		return "notice/patchNoteView";
	}

}