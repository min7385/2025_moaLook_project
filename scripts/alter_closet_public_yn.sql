-- use_yn(사용여부) → public_yn(공개여부)
-- 로컬/운영 기존 DB에 1회 실행

ALTER TABLE moalook.closet RENAME COLUMN use_yn TO public_yn;

COMMENT ON COLUMN moalook.closet.public_yn IS '공개여부(Y:공개, N:비공개)';

-- 기본값은 비공개
ALTER TABLE moalook.closet MODIFY (public_yn DEFAULT 'N');

COMMIT;
