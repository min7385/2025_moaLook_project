-- 옷장 좋아요 테이블 (로컬/운영 기존 DB 1회 실행)

CREATE TABLE moalook.closet_like (
    closet_no   NUMBER       NOT NULL,
    mem_id      VARCHAR2(50) NOT NULL,
    create_date DATE         DEFAULT SYSDATE NOT NULL,
    create_id   VARCHAR2(50),
    create_ip   VARCHAR2(45),
    update_id   VARCHAR2(50),
    update_date DATE,
    update_ip   VARCHAR2(45),
    CONSTRAINT pk_closet_like PRIMARY KEY (closet_no, mem_id),
    CONSTRAINT fk_closet_like_closet FOREIGN KEY (closet_no) REFERENCES moalook.closet (closet_no) ON DELETE CASCADE,
    CONSTRAINT fk_closet_like_member FOREIGN KEY (mem_id) REFERENCES moalook.members (mem_id)
);

COMMENT ON TABLE moalook.closet_like IS '옷장 좋아요(찜)';

COMMIT;
