package com.future.my.notice.web;

import java.util.List;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.future.my.member.vo.MemberVO;
import com.future.my.notice.service.NoticeService;
import com.future.my.notice.vo.NoticeSearchVO;
import com.future.my.notice.vo.NoticeVO;

@Controller
public class NoticeController {

	@Autowired
	NoticeService noticeService;

	@RequestMapping("/patchNoteView")
	public String patchNoteView(HttpSession session, Model model, @ModelAttribute("searchVO") NoticeSearchVO searchVO) {
		List<NoticeVO> patchNoteList = noticeService.getPatchNoteList(searchVO);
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

	@RequestMapping("/patchNoteDetailView")
	public String patchNoteDetailView(int noticeNo, HttpSession session, Model model) throws Exception {
		String csrfToken = UUID.randomUUID().toString();
		session.setAttribute("csrfToken", csrfToken);
		model.addAttribute("csrfToken", csrfToken);

		NoticeVO notice = noticeService.getPatchNote(noticeNo);
		model.addAttribute("notice", notice);
		model.addAttribute("canWrite", isWriter(session));
		return "notice/patchNoteDetailView";
	}

	@RequestMapping("/patchNoteUpdateDo")
	public String patchNoteUpdateDo(NoticeVO notice, HttpSession session, HttpServletRequest request,
			@RequestParam(value = "csrfToken", required = false) String csrfToken,
			RedirectAttributes redirectAttributes) throws Exception {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || !isWriter(session)) {
			return "redirect:/patchNoteView";
		}
		if (!isValidCsrf(session, csrfToken)) {
			return "redirect:/patchNoteView";
		}
		if (notice.getNoticeTitle() == null || notice.getNoticeTitle().trim().length() == 0
				|| notice.getNoticeContent() == null || notice.getNoticeContent().trim().length() == 0) {
			return "redirect:/patchNoteDetailView?noticeNo=" + notice.getNoticeNo();
		}
		if (notice.getNoticeVersion() != null && notice.getNoticeVersion().trim().length() == 0) {
			notice.setNoticeVersion(null);
		}
		notice.setUpdateId(login.getMemId());
		notice.setUpdateIp(request.getRemoteAddr());
		noticeService.updatePatchNote(notice);
		redirectAttributes.addFlashAttribute("msg", "변경사항이 저장되었습니다.");
		return "redirect:/patchNoteDetailView?noticeNo=" + notice.getNoticeNo();
	}

	@RequestMapping("/patchNoteDeleteDo")
	public String patchNoteDeleteDo(int noticeNo, HttpSession session,
			@RequestParam(value = "csrfToken", required = false) String csrfToken) throws Exception {
		if (!isWriter(session)) {
			return "redirect:/patchNoteView";
		}
		if (!isValidCsrf(session, csrfToken)) {
			return "redirect:/patchNoteView";
		}
		noticeService.deletePatchNote(noticeNo);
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

	private boolean isValidCsrf(HttpSession session, String csrfToken) {
		Object saved = session.getAttribute("csrfToken");
		return saved != null && saved.equals(csrfToken);
	}

}
