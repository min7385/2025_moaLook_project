package com.future.my.visit.dao;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface IDailyVisitDAO {

	public int recordVisit(@Param("memId") String memId);

	public int getTodayCount();
}
