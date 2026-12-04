package com.future.my.closet.vo;

public class ClosetSearchVO extends PagingVO {
	
	private String searchWord;
	private String searchType;
	private String searchCategory;
	private String season;
	private Integer styleType;
	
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

	public String getSeason() {
		return season;
	}
	public void setSeason(String season) {
		this.season = season;
	}
	public Integer getStyleType() {
		return styleType;
	}
	public void setStyleType(Integer styleType) {
		this.styleType = styleType;
	}
	
	@Override
	public String toString() {
		return "ClosetSearchVO [" + "super=" + super.toString() + ","
				+ " + searchWord=" + searchWord + ", searchType=" + searchType
				+ ", searchCategory=" + searchCategory + ", season=" + season + ", styleType=" + styleType + "]";
	}
	
}
