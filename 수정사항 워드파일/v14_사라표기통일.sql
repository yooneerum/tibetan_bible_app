-- v14 사라 표기 통일: སེར་རཱ → སར་རཱ (4절, 5곳)
-- DB Browser for SQLite: [SQL 실행] 탭에서 전체 실행 후 [변경사항 쓰기]

-- 롬 4:19 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'སེར་རཱ', 'སར་རཱ') WHERE v_id = 4897 AND book_id = 6 AND chapter = 4 AND verse = 19;
-- 롬 9:9 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'སེར་རཱ', 'སར་རཱ') WHERE v_id = 5020 AND book_id = 6 AND chapter = 9 AND verse = 9;
-- 히 11:11 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'སེར་རཱ', 'སར་རཱ') WHERE v_id = 7038 AND book_id = 19 AND chapter = 11 AND verse = 11;
-- 벧전 3:6 (2곳)
UPDATE t_bible SET content = REPLACE(content, 'སེར་རཱ', 'སར་རཱ') WHERE v_id = 7285 AND book_id = 21 AND chapter = 3 AND verse = 6;
