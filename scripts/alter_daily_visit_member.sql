-- 일일 방문자: 로그인 mem_id 기준 (로컬/운영 기존 DB 1회)

CREATE TABLE moalook.daily_visit_member (
    visit_date  DATE         NOT NULL,
    mem_id      VARCHAR2(50) NOT NULL,
    create_date DATE         DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_daily_visit_member PRIMARY KEY (visit_date, mem_id),
    CONSTRAINT fk_daily_visit_member FOREIGN KEY (mem_id) REFERENCES moalook.members (mem_id)
);

COMMENT ON TABLE moalook.daily_visit_member IS '일일 방문자(로그인한 mem_id, 하루 1회)';

COMMIT;
