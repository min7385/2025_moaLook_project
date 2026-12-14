-- public_yn 기본값: 비공개(N)
-- 로컬/운영 기존 DB에 1회 실행

ALTER TABLE moalook.closet MODIFY (public_yn DEFAULT 'N');

COMMIT;
