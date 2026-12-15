package com.future.my.visit.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.future.my.visit.dao.IDailyVisitDAO;

@Service
public class DailyVisitService {

	@Autowired
	IDailyVisitDAO dao;

	public void recordVisit(String memId) {
		if (memId == null || memId.length() == 0) {
			return;
		}
		dao.recordVisit(memId);
	}

	public int getTodayCount() {
		return dao.getTodayCount();
	}
}
