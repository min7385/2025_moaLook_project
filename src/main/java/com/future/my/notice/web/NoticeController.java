package com.future.my.notice.web;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.future.my.member.vo.MemberVO;
import com.future.my.notice.service.NoticeService;
import com.future.my.notice.vo.NoticeVO;

@Controller
public class NoticeController {

	@Autowired
	NoticeService noticeService;

	@RequestMapping("/patchNoteView")
	public String patchNoteView(HttpSession session, Model model) {
		List<NoticeVO> patchNoteList = noticeService.getPatchNoteList();
		model.addAttribute("patchNoteList", patchNoteList);
		model.addAttribute("canWrite", isWriter(session));
		return "notice/patchNoteView";
	}

	@RequestMapping("/patchNoteWriteView")
	public String patchNoteWriteView(HttpSession session) {
		if (!isWriter(session)) {
			return "redirect:/patchNoteView";
		}
		return "notice/patchNoteWriteView";
	}

	@RequestMapping("/patchNoteWriteDo")
	public String patchNoteWriteDo(NoticeVO notice, HttpSession session) throws Exception {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || !isWriter(session)) {
			return "redirect:/patchNoteView";
		}
		if (notice.getNoticeTitle() == null || notice.getNoticeTitle().trim().length() == 0
				|| notice.getNoticeContent() == null || notice.getNoticeContent().trim().length() == 0) {
			return "redirect:/patchNoteWriteView";
		}
		if (notice.getNoticeVersion() != null && notice.getNoticeVersion().trim().length() == 0) {
			notice.setNoticeVersion(null);
		}
		notice.setMemId(login.getMemId());
		noticeService.writePatchNote(notice);
		return "redirect:/patchNoteView";
	}

	// session 검증(관리자만 글작성 가능)
	private boolean isWriter(HttpSession session) {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null) {
			return false;
		}
		String writerId = System.getenv("PATCH_WRITER_ID");
		return writerId != null && writerId.equals(login.getMemId());
	}

}