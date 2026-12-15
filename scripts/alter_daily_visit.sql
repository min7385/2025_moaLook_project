-- 일일 방문자 수 테이블 (로컬/운영 기존 DB 1회 실행)

CREATE TABLE moalook.daily_visit (
    visit_date DATE   NOT NULL,
    visit_cnt  NUMBER DEFAULT 0 NOT NULL,
    CONSTRAINT pk_daily_visit PRIMARY KEY (visit_date)
);

COMMENT ON TABLE moalook.daily_visit IS '일일 방문자 수(세션 기준)';

COMMIT;
