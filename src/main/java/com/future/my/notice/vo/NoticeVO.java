package com.future.my.notice.vo;

public class NoticeVO {

	private int noticeNo;
	private String noticeType;
	private String noticeTitle;
	private String noticeContent;
	private String noticeVersion;
	private String memId;
	private String createDate;
	private String updateId;
	private String updateIp;

	public NoticeVO() {
	}

	public int getNoticeNo() {
		return noticeNo;
	}
	public void setNoticeNo(int noticeNo) {
		this.noticeNo = noticeNo;
	}
	public String getNoticeType() {
		return noticeType;
	}
	public void setNoticeType(String noticeType) {
		this.noticeType = noticeType;
	}
	public String getNoticeTitle() {
		return noticeTitle;
	}
	public void setNoticeTitle(String noticeTitle) {
		this.noticeTitle = noticeTitle;
	}
	public String getNoticeContent() {
		return noticeContent;
	}
	public void setNoticeContent(String noticeContent) {
		this.noticeContent = noticeContent;
	}
	public String getNoticeVersion() {
		return noticeVersion;
	}
	public void setNoticeVersion(String noticeVersion) {
		this.noticeVersion = noticeVersion;
	}
	public String getMemId() {
		return memId;
	}
	public void setMemId(String memId) {
		this.memId = memId;
	}
	public String getCreateDate() {
		return createDate;
	}
	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}
	public String getUpdateId() {
		return updateId;
	}
	public void setUpdateId(String updateId) {
		this.updateId = updateId;
	}
	public String getUpdateIp() {
		return updateIp;
	}
	public void setUpdateIp(String updateIp) {
		this.updateIp = updateIp;
	}

	@Override
	public String toString() {
		return "NoticeVO [noticeNo=" + noticeNo + ", noticeType=" + noticeType
				+ ", noticeTitle=" + noticeTitle + ", noticeContent=" + noticeContent
				+ ", noticeVersion=" + noticeVersion + ", memId=" + memId
				+ ", createDate=" + createDate + "]";
	}
}