package com.future.my.closet.vo;

import java.util.List;

public class ClosetSearchVO extends PagingVO {
	
	private String searchWord;
	private String searchType;
	private String searchCategory;
	private List<String> season;
	private List<Integer> styleType;
	private String loginMemId;
	/** true면 공개 글만 (둘러보기) */
	private boolean publicOnly;
	/** "Y"면 내가 좋아요한 글만 */
	private String likedOnly;
	/** latest | oldest | like */
	private String sortType;
	
	public String getSearchWord() {
		return searchWord;
	}
	public void setSearchWord(String searchWord) {
		this.searchWord = searchWord;
	}
	public String getSearchType() {
		return searchType;
	}
	public void setSearchType(String searchType) {
		this.searchType = searchType;
	}
	public String getSearchCategory() {
		return searchCategory;
	}
	public void setSearchCategory(String searchCategory) {
		this.searchCategory = searchCategory;
	}

	public List<String> getSeason() {
		return season;
	}
	public void setSeason(List<String> season) {
		this.season = season;
	}
	public List<Integer> getStyleType() {
		return styleType;
	}
	public void setStyleType(List<Integer> styleType) {
		this.styleType = styleType;
	}
	public String getLoginMemId() {
		return loginMemId;
	}
	public void setLoginMemId(String loginMemId) {
		this.loginMemId = loginMemId;
	}
	public boolean isPublicOnly() {
		return publicOnly;
	}
	public void setPublicOnly(boolean publicOnly) {
		this.publicOnly = publicOnly;
	}
	public String getLikedOnly() {
		return likedOnly;
	}
	public void setLikedOnly(String likedOnly) {
		this.likedOnly = likedOnly;
	}
	public String getSortType() {
		return sortType;
	}
	public void setSortType(String sortType) {
		this.sortType = sortType;
	}
	
	@Override
	public String toString() {
		return "ClosetSearchVO [" + "super=" + super.toString() + ","
				+ " + searchWord=" + searchWord + ", searchType=" + searchType
				+ ", searchCategory=" + searchCategory + ", season=" + season
				+ ", styleType=" + styleType + ", loginMemId=" + loginMemId
				+ ", publicOnly=" + publicOnly + ", likedOnly=" + likedOnly
				+ ", sortType=" + sortType + "]";
	}
	
}
