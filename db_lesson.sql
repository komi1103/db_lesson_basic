-- Q1
CREATE TABLE departments(
  department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(20)  NOT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

-- Q3
departments
INSERT INTO departments(name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

people
INSERT INTO people(name, email, department_id, age, gender)
VALUES
('ルフィ', 'mugiwara@onepiece.com', 4, 19, 1),
('ゾロ', 'kaizokugari@onepiece.com', 1, 21, 1),
('ナミ', 'dorobouneko@onepiece.com', 3, 20, 2),
('ウソップ', 'got@onepiece.com', 2, 19, 1),
('サンジ', 'kuroasi@onepiece.com', 1, 21, 1),
('チョッパー', 'wataamelover@onepiece.com', 2, 17, 1),
('ロビン', 'akumakids@onepiece.com', 5, 30, 2),
('フランキー', 'tetujin@onepiece.com', 2, 36, 1),
('ブルック', 'soulking@onepiece.com', 2, 90, 1),
('ジンベエ', 'kaikyou@onepiece.com', 1, 46, 1);

reports
INSERT INTO reports(person_id, content)
VALUES
(7, 'この海で一番自由な奴が海賊王だ！'),
(8, 'おれはもう！二度と敗けねぇから！'),
(9, '好きなのはお金とミカン'),
(10, 'ごめーん!!意地はってごめーん、おれが悪かったぁー'),
(11, 'たとえ死んでもおれは女は蹴らん！'),
(12, 'うれしくねぇーぞ、コノヤロー'),
(13, '生きたい、私も海に連れてって！'),
(14, 'ん～～～スーーパーーーー！'),
(15, 'パンツ見せてもらっても良いですか？'),
(16, '失った物ばかり数えるな、無いものは無い。');

-- Q4
SELECT * FROM people;

UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 3 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 5 WHERE person_id = 6;

-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
peopleテーブルからdepartment_idカラムの値が1のレコードに限定してcreated_atの値が昇順になるよう並べ替えたうえでname,email,ageカラムのみのテーブルを取得する。

-- Q7
SELECT name FROM people WHERE gender = 1 AND age BETWEEN 40 AND 49
UNION
SELECT name FROM people WHERE gender = 2 AND age BETWEEN 20 AND 29;

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age;

-- Q9
開発部に所属している女性の平均年齢を取得してください。
SELECT AVG(age) AS average_age FROM people WHERE gender = 2 AND department_id = 2;

-- Q10
SELECT p.name, d.name, r.content
FROM people p 
JOIN departments d ON p.department_id = d.department_id
RIGHT JOIN reports r ON p.person_id = r.person_id

-- Q11
SELECT p.name FROM people p LEFT OUTER JOIN reports r USING (person_id) WHERE r.content IS NULL;