-- v15 그리스도 오타 표기 수정 (7절). v15_수정1231.sql과 함께 실행
-- DB Browser for SQLite: [SQL 실행] 탭에서 전체 실행 후 [변경사항 쓰기]

-- 고전 15:31 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རིའི་སོ་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 5605 AND book_id = 7 AND chapter = 15 AND verse = 31;
-- 갈 2:16 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རིའི་སོ་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 5952 AND book_id = 9 AND chapter = 2 AND verse = 16;
-- 골 2:9 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རའི་སི་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 6358 AND book_id = 12 AND chapter = 2 AND verse = 9;
-- 골 2:10 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རའི་སི་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 6359 AND book_id = 12 AND chapter = 2 AND verse = 10;
-- 딤전 1:12 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁིར་རིའི་སི་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 6563 AND book_id = 15 AND chapter = 1 AND verse = 12;
-- 벧후 1:1 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རིའི་ཤི་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE v_id = 7335 AND book_id = 22 AND chapter = 1 AND verse = 1;
-- 벧후 1:14 (1곳)
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རིའི་སི་ཐས', 'ཁི་རི་སི་ཐོས') WHERE v_id = 7348 AND book_id = 22 AND chapter = 1 AND verse = 14;
