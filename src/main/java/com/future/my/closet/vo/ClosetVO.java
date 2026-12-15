package com.future.my.closet.vo;

import com.future.my.closet.enums.StyleType;
import java.util.List;

public class ClosetVO {
	
	private Integer closetNo;
	private String closetTitle;
	private String closetContent;
	private String memId;
	private String memName;
	private String createDate;
	private String updateDate;
	private Integer styleType;
	private List<String> seasonList;
	private String closetImgPath;
	private String publicYn;
	private String likedYn;
	private Integer likeCnt;
	
	public String getClosetImgPath() {
		return closetImgPath;
	}
	public void setClosetImgPath(String closetImgPath) {
		this.closetImgPath = closetImgPath;
	}
	public Integer getClosetNo() {
		return closetNo;
	}
	public void setClosetNo(Integer closetNo) {
		this.closetNo = closetNo;
	}
	public String getClosetTitle() {
		return closetTitle;
	}
	public void setClosetTitle(String closetTitle) {
		this.closetTitle = closetTitle;
	}
	public String getClosetContent() {
		return closetContent;
	}
	public void setClosetContent(String closetContent) {
		this.closetContent = closetContent;
	}
	public String getMemId() {
		return memId;
	}
	public void setMemId(String memId) {
		this.memId = memId;
	}
	public String getMemName() {
		return memName;
	}
	public void setMemName(String memName) {
		this.memName = memName;
	}
	public String getCreateDate() {
		return createDate;
	}
	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}
	public String getUpdateDate() {
		return updateDate;
	}
	public void setUpdateDate(String updateDate) {
		this.updateDate = updateDate;
	}
	public Integer getStyleType() {
		return styleType;
	}
	public void setStyleType(Integer styleType) {
		this.styleType = styleType;
	}
	public List<String> getSeasonList() {
		return seasonList;
	}
	public void setSeasonList(List<String> seasonList) {
		this.seasonList = seasonList;
	}
	public String getPublicYn() {
		return publicYn;
	}
	public void setPublicYn(String publicYn) {
		this.publicYn = publicYn;
	}
	public String getLikedYn() {
		return likedYn;
	}
	public void setLikedYn(String likedYn) {
		this.likedYn = likedYn;
	}
	public Integer getLikeCnt() {
		return likeCnt;
	}
	public void setLikeCnt(Integer likeCnt) {
		this.likeCnt = likeCnt;
	}
	
	// 메서드 추가: input 태그의 value를 텍스트로 변환 
    public String getStyleTypeName() {
        if (this.styleType == null) {
            return StyleType.UNKNOWN.getDescription();
        }
        return StyleType.getDescriptionByCode(this.styleType);
    }
    
	@Override
	public String toString() {
		return "ClosetVO [closetNo=" + closetNo + ", closetTitle=" + closetTitle + ", closetContent=" + closetContent
				+ ", memId=" + memId + ", memName=" + memName + ", createDate=" + createDate + ", updateDate="
				+ updateDate + ", styleType=" + styleType + ", closetImgPath=" + closetImgPath
				+ ", seasonList=" + seasonList + ", publicYn=" + publicYn + "]";
	}

}
