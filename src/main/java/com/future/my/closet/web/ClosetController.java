package com.future.my.closet.web;

import java.io.File;
import java.util.List;
import java.util.UUID;
import java.util.ArrayList;
import java.io.FileInputStream;
import java.io.OutputStream;

import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.bind.annotation.PathVariable;

import com.future.my.closet.service.ClosetService;
import com.future.my.closet.vo.ClosetSearchVO;
import com.future.my.closet.vo.ClosetVO;
import com.future.my.member.vo.MemberVO;

@Controller
public class ClosetController {
	
	@Autowired
	ClosetService closetService;
	
	@RequestMapping("/closetView")
	// 기존 closetView 메서드를 페이징 및 검색 기능을 포함하도록 변경
	public String closetView(Model model, HttpSession session, @ModelAttribute("searchVO") ClosetSearchVO searchVO) {
		
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null) {
			return "redirect:/registView";
		}

		List<ClosetVO> closetList = closetService.getClosetList(searchVO);
		model.addAttribute("closetList", closetList);
		
		// 디버깅 용도
//		System.out.println("--- ClosetSearchVO Debug Info ---");
//		System.out.println("totalRowCount (전체 게시글 수): " + searchVO.getTotalRowCount());
//		System.out.println("ClosetSearchVO.curPage (현재 페이지): " + searchVO.getCurPage());
//		System.out.println("ClosetSearchVO.rowSizePerPage (페이지당 레코드 수): " + searchVO.getRowSizePerPage());
//		System.out.println("ClosetSearchVO.pageSize (페이지 리스트 크기): " + searchVO.getPageSize());
//		System.out.println("ClosetSearchVO.firstRow (시작 레코드): " + searchVO.getFirstRow());
//		System.out.println("ClosetSearchVO.lastRow (마지막 레코드): " + searchVO.getLastRow());
//		System.out.println("ClosetSearchVO.totalPageCount (총 페이지 수): " + searchVO.getTotalPageCount());
//		System.out.println("ClosetSearchVO.firstPage (페이지네이션 시작): " + searchVO.getFirstPage());
//		System.out.println("ClosetSearchVO.lastPage (페이지네이션 끝): " + searchVO.getLastPage());
//		System.out.println("ClosetSearchVO.searchType: " + searchVO.getSearchType());
//		System.out.println("ClosetSearchVO.searchWord: " + searchVO.getSearchWord());
//		System.out.println("ClosetSearchVO.searchCategory: " + searchVO.getSearchCategory());
//		System.out.println("-------------------------");
		
		return "closet/closetView";
	}
	
	@RequestMapping("/closetWriteView")
	public String closetWriteView(HttpSession session) {
		
		if(session.getAttribute("login") == null) {
			return "redirect:/registView";
		}
		
		return "closet/closetWriteView";
	}
	
	@RequestMapping("/closetWriteDo")
	public String closetWriteDo(ClosetVO closet, HttpSession session
							, @RequestParam(value = "closetImg", required = false) MultipartFile closetImg
							, @RequestParam(value = "season", required = false) String[] seasons) throws Exception {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if(login == null) {
			return "redirect:/loginView";
		}
		closet.setMemId(login.getMemId());
		
		System.out.println("closetTitle = " + closet.getClosetTitle());
		System.out.println("styleType = " + closet.getStyleType());
		
		// 파일 업로드 처리 로직 시작
		if(closetImg != null && !closetImg.isEmpty()) {
			// 1. 파일이 저장될 서버의 물리적 경로 설정
			// 실제 운영 환경에서는 이 경로를 외부 설정 파일(properties)에서 읽어오기를 권장.
			// 웹 서버(톰캣)가 접근 가능한 경로로 설정
			String uploadPath = "/data/upload/";
			// 2. 업로드 디렉토리가 없으면 생성(필수)
			File uploadDir = new File(uploadPath);
			if(!uploadDir.exists()) {
				uploadDir.mkdirs();
			}
			
			// 3. 원본 파일명 가져오기
			// String originalFileName = closetImg.getOriginalFilename();
			
			// // 4. 고유 파일명 생성(UUID 사용)
			// // 파일 확장자 추출
			// String fileExtension = "";
			// int dotIndex = originalFileName.lastIndexOf(".");
			// if(dotIndex > 0 && dotIndex < originalFileName.length() -1) {
			// 	fileExtension = originalFileName.substring(dotIndex);
			// }
			// // UUID와 현재 시간 조합
			// String storedFileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString() + fileExtension;
			
			// // 5. 서버에 저장할 파일 객체 생성
			// File destFile = new File(uploadPath + storedFileName);
			

			// try {
			// 	// 6. 파일 저장 실행
			// 	closetImg.transferTo(destFile);
				
			// 	// 7. ClosetVO에 저장된 파일 정보 설정
			// 	closet.setClosetImgPath(storedFileName);
			// 	System.out.println("이미지 파일이 성공적으로 저장됨: " + destFile.getAbsolutePath());

			// } catch (Exception e) {
			// 	e.printStackTrace();
			// }

			// 2026.12.4 new 파일 업로드
			String fileExtension = imageExtension(closetImg.getOriginalFilename());
			if (fileExtension == null) {
				closet.setClosetImgPath(null);
			} else {
				String storedFileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString() + fileExtension;
				File destFile = new File(uploadPath + storedFileName);
				try {
					closetImg.transferTo(destFile);
					closet.setClosetImgPath(storedFileName);
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		}else {
			// 파일이 업로드 되지 않았거나 비어있는 경우
			System.out.println("이미지 파일이 업로드 되지 않았거나 비어있습니다");
			closet.setClosetImgPath(null);
		}
		// 파일 업로드 처리 로직 종료
		
		closet.setSeasonList(toSeasonList(seasons));
		closetService.writeCloset(closet);
		
		return "redirect:/closetView";
	}
	
	@RequestMapping("/closetDetailView")
	public String closetDetailView(int closetNo, HttpSession session, Model model) throws Exception{
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null){
			return "redirect:/registView";
		}

		// 2026.12.4 이 화면에서 연 수정·삭제만 통과시키는 값
		String csrfToken = UUID.randomUUID().toString();
		session.setAttribute("csrfToken", csrfToken);
		model.addAttribute("csrfToken", csrfToken);

		ClosetVO closet = closetService.getCloset(closetNo);
		model.addAttribute("closet", closet);
		
		return "closet/closetDetailView";
	}

	@RequestMapping("/closetUpdateDo")
	public String closetUpdateDo(ClosetVO closet, HttpSession session,
			@RequestParam(value = "closetImg", required = false) MultipartFile closetImg,
			@RequestParam(value = "csrfToken", required = false) String csrfToken,
			@RequestParam(value = "seasons", required = false) String[] seasons,
			RedirectAttributes RedirectAttributes) throws Exception {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null) {
			return "redirect:/registView";
		}

		// 2026.12.4 상세 화면에서 발급한 값과 다르면 수정하지 않음
		if (!isValidCsrf(session, csrfToken)) {
			return "redirect:/closetView";
		}

		closet.setMemId(login.getMemId());
		closet.setSeasonList(toSeasonList(seasons));

		if (closetImg != null && !closetImg.isEmpty()) {
			String uploadPath = "/data/upload/";
			File uploadDir = new File(uploadPath);
			if (!uploadDir.exists()) {
				uploadDir.mkdirs();
			}
			// String originalFileName = closetImg.getOriginalFilename();
			// String fileExtension = "";
			// int dotIndex = originalFileName.lastIndexOf(".");
			// if (dotIndex > 0 && dotIndex < originalFileName.length() - 1) {
			// 	fileExtension = originalFileName.substring(dotIndex);
			// }
			// String storedFileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString() + fileExtension;
			// File destFile = new File(uploadPath + storedFileName);
			// try {
			// 	closetImg.transferTo(destFile);
			// 	closet.setClosetImgPath(storedFileName);
			// } catch (Exception e) {
			// 	e.printStackTrace();
			// }
			
			// 2026.12.4 new 파일업로드
			String fileExtension = imageExtension(closetImg.getOriginalFilename());
			if (fileExtension != null) {
				String storedFileName = System.currentTimeMillis() + "_" + UUID.randomUUID().toString() + fileExtension;
				File destFile = new File(uploadPath + storedFileName);
				try {
					closetImg.transferTo(destFile);
					closet.setClosetImgPath(storedFileName);
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
		}
		closetService.updateCloset(closet);
		RedirectAttributes.addFlashAttribute("msg", "변경사항이 저장되었습니다.");
		return "redirect:/closetDetailView?closetNo=" + closet.getClosetNo();
	}

	@RequestMapping("/closetDeleteDo")
	public String closetDeleteDo(int closetNo, HttpSession session,
								@RequestParam(value = "csrfToken", required = false) String csrfToken) throws Exception {
		MemberVO login = (MemberVO) session.getAttribute("login");
		if (login == null || login.getMemId() == null){
			return "redirect:/registView";
		}

		// 2026.12.4 상세 화면에서 발급한 값과 다르면 삭제하지 않음
		if (!isValidCsrf(session, csrfToken)) {
			return "redirect:/closetView";
		}

		ClosetVO closet = new ClosetVO();
		closet.setClosetNo(closetNo);
		closet.setMemId(login.getMemId());
		closetService.deleteCloset(closet);
		System.out.println("옷장(게시물)이 삭제되었습니다.");
		return "redirect:/closetView";
	}

	// 기존 계절을 지우고, 선택한 계절 저장
	private List<String> toSeasonList(String[] seasons) {
		List<String> list = new ArrayList<String>();
		if (seasons == null) {
			return list;
		}
		for (int i = 0; i < seasons.length; i++) {
			list.add(seasons[i]);
		}
		return list;
	}

	// 2026.12.4 확장자 jpg, jpeg, png, gif, webp만 허용
	private String imageExtension(String fileName) {
		if (fileName == null) {
			return null;
		}
		int dotIndex = fileName.lastIndexOf(".");
		if (dotIndex < 0 || dotIndex >= fileName.length() - 1) {
			return null;
		}
		String ext = fileName.substring(dotIndex + 1).toLowerCase();
		if ("jpg".equals(ext) || "jpeg".equals(ext) || "png".equals(ext) || "gif".equals(ext) || "webp".equals(ext)) {
			return "." + ext;
		}
		return null;
	}

	// 2026.12.4 세션에 저장한 값과 요청 값이 같은지 확인
	private boolean isValidCsrf(HttpSession session, String csrfToken) {
		Object saved = session.getAttribute("csrfToken");
		return saved != null && saved.equals(csrfToken);
	}

	// 2026.12.4 이미지 확장자만 열고, 그 외 주소는 404
	@RequestMapping("/uploaded_images/{fileName:.+}")
	public void uploadedImage(@PathVariable("fileName") String fileName, HttpServletResponse response) throws Exception {
		String ext = imageExtension(fileName);
		File uploadDir = new File("/data/upload/");
		File file = new File(uploadDir, fileName);
		// 이미지가 아니거나 업로드 폴더 밖을 가리키면 열지 않음
		if (ext == null || fileName.indexOf("/") >= 0 || fileName.indexOf("\\") >= 0
				|| !file.isFile() || !file.getCanonicalPath().startsWith(uploadDir.getCanonicalPath())) {
			response.sendError(404);
			return;
		}
		// 브라우저가 HTML로 실행하지 않도록 이미지 타입으로 지정
		if (".jpg".equals(ext) || ".jpeg".equals(ext)) {
			response.setContentType("image/jpeg");
		} else if (".png".equals(ext)) {
			response.setContentType("image/png");
		} else if (".gif".equals(ext)) {
			response.setContentType("image/gif");
		} else if (".webp".equals(ext)) {
			response.setContentType("image/webp");
		}
		FileInputStream in = null;
		OutputStream out = null;
		try {
			in = new FileInputStream(file);
			out = response.getOutputStream();
			byte[] buf = new byte[4096];
			int len;
			while ((len = in.read(buf)) != -1) {
				out.write(buf, 0, len);
			}
		} finally {
			if (in != null) {
				in.close();
			}
			if (out != null) {
				out.close();
			}
		}
	}
}
