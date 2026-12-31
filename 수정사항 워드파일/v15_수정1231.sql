-- v15 본문 수정
-- DB Browser for SQLite: [SQL 실행] 탭에서 전체 실행 후 [변경사항 쓰기]

-- 1) 절 수정 (7절)
-- 마 27:50
UPDATE t_bible SET content = 'ཡེ་ཤུས་ཡང་བསྐྱར་གསུང་སྐད་ཆེན་པོ་བསྐྱོན་ནས་ཐུགས་ཉིད་བློས་བཏང་གནང་པ་རེད།' WHERE v_id = 1035 AND book_id = 1 AND chapter = 27 AND verse = 50;
-- 마 27:59
UPDATE t_bible SET content = 'ཡོ་སེབ་ཀྱིས་སྐུ་ཕུང་ལེན་ནས་རས་གཙང་མས་བཏུམས་པ་དང་།' WHERE v_id = 1044 AND book_id = 1 AND chapter = 27 AND verse = 59;
-- 마 27:60
UPDATE t_bible SET content = 'བྲག་བརྐོས་ནས་བཟོས་པའི་སོ་སོའི་དུར་ས་གསར་པའི་ནང་ལ་སྐུ་ཕུང་དེ་སྦེད་པ་རེད། དེ་ནས་ཁོང་གིས་རྡོ་ཆེན་པོ་ཞིག་སྒྲིལ་ནས་དུར་སའི་སྒོ་བཀག་བྱས་ཕྱིན་པ་རེད།' WHERE v_id = 1045 AND book_id = 1 AND chapter = 27 AND verse = 60;
-- 마 27:65
UPDATE t_bible SET content = 'པི་ལ་ཏུས་ཁོ་ཚོ་ལ། “ཁྱེད་རང་ཚོ་ལ་སྲུང་དམག་ཡོད་རེད། ཕྱིན་ནས་ཁོ་རང་ཚོ་ལ་དེ་སྲུང་འཇུག་དང” ཞེས་བཤད་པ་རེད།' WHERE v_id = 1050 AND book_id = 1 AND chapter = 27 AND verse = 65;
-- 마 28:14
UPDATE t_bible SET content = 'གལ་སྲིད་སྤྱི་ཁྱབ་ཀྱིས་འདི་གོ་ན། ང་ཚོས་ཁོང་ལ་སྐད་ཆ་ཡག་པོ་བཤད་ཀྱི་ཡིན། རང་ཚོ་ལ་རྙོག་དྲ་ཡོང་གི་མ་རེད” ཅེས་བཤད་པ་རེད།' WHERE v_id = 1065 AND book_id = 1 AND chapter = 28 AND verse = 14;
-- 마 28:19
UPDATE t_bible SET content = 'བྱས་ཙང་ཁྱེད་རང་ཚོ་ཕྱིན་ནས་མི་རིགས་ཚང་མ་དགེ་ཕྲུག་བཟོས་དང་། ཡབ་དང་སྲས་དང་དམ་པའི་ཐུགས་ཉིད་ཀྱི་མཚན་གྱི་སྒོ་ནས་ཁོ་ཚོར་ཁྲུས་གསོལ་བརྒྱབ་དང་།' WHERE v_id = 1070 AND book_id = 1 AND chapter = 28 AND verse = 19;
-- 막 1:1
UPDATE t_bible SET content = 'དཀོན་མཆོག་གི་སྲས་ཡེ་ཤུ་ཁི་རི་སི་ཐོའི་གཏམ་བཟང་འདི་འདྲ་འགོ་འཛུགས་ཀྱི་ཡོད་རེད།' WHERE v_id = 1072 AND book_id = 2 AND chapter = 1 AND verse = 1;

-- 2) 그리스도 표기 통일: ཁི་རིའི་སི་ཐོ → ཁི་རི་སི་ཐོ
UPDATE t_bible SET content = REPLACE(content, 'ཁི་རིའི་སི་ཐོ', 'ཁི་རི་སི་ཐོ') WHERE instr(content, 'ཁི་རིའི་སི་ཐོ') > 0;
