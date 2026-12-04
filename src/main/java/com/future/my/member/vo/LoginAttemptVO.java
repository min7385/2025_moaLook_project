package com.future.my.member.vo;

public class LoginAttemptVO {

	private String memId;
	private String successYn;

	public String getMemId() {
        return memId;
    }
    public void setMemId(String memId) {
        this.memId = memId;
    }
    public String getSuccessYn() {
        return successYn;
    }
    public void setSuccessYn(String successYn) {
        this.successYn = successYn;
    }

	@Override
	public String toString() {
		return "LoginAttemptVO [memId=" + memId + ", successYn=" + successYn + "]";
	}
}
