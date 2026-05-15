CREATE DATABASE final;
USE final;


-- BẢNG 1: TEAMS
CREATE TABLE TEAMS(
	team_id INT PRIMARY KEY AUTO_INCREMENT,
	team_name VARCHAR(100) NOT NULL,
	founded_year VARCHAR(4) NOT NULL CHECK(founded_year < '2026'),
	stadium VARCHAR(100) NOT NULL,
	ranking_position INT DEFAULT 0

);


-- BẢNG 2: COACHES
CREATE TABLE COACHES(
	coach_id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(100) NOT NULL,
	nationality VARCHAR(50) NOT NULL,
	experience_years INT DEFAULT 0,
	team_id INT,
	FOREIGN KEY (team_id) REFERENCES TEAMS(team_id)

);


-- BẢNG 3: PLAYERS
CREATE TABLE PLAYERS(
	player_id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(100) NOT NULL,
	jersey_number INT NOT NULL,
	position VARCHAR(50) NOT NULL,
	salary DECIMAL(12,2) NOT NULL,
	team_id INT,
	FOREIGN KEY (team_id) REFERENCES TEAMS(team_id)

);


-- BẢNG 4: MATCHES
CREATE TABLE MATCHES(
	match_id INT PRIMARY KEY AUTO_INCREMENT,
	home_team_id INT,
	FOREIGN KEY (home_team_id) REFERENCES TEAMS(team_id),
	away_team_id INT,
	FOREIGN KEY (away_team_id) REFERENCES TEAMS(team_id),
	match_date DATETIME NOT NULL,
	stadium VARCHAR(100) NOT NULL,
	match_status VARCHAR(30) DEFAULT 'Scheduled'


);



-- BẢNG 5: PLAYER_STATISTICS
CREATE TABLE PLAYER_STATISTICS(
	stat_id INT PRIMARY KEY AUTO_INCREMENT,
	player_id INT,
	FOREIGN KEY (player_id) REFERENCES PLAYERS(player_id),
	match_id INT,
	FOREIGN KEY (match_id) REFERENCES MATCHES(match_id),
	goals INT DEFAULT 0,
	assists INT DEFAULT 0,
	yellow_cards INT DEFAULT 0,
	rating_score DECIMAL(3,1) DEFAULT 0

);


-- Câu 1 – INSERT (15 điểm)
-- BẢNG 1: TEAMS (Đội bóng)
INSERT INTO TEAMS
VALUES
	(1, 'Manchester City', '1880', 'Etihad Stadium', 1),
	(2, 'Real Madrid', '1902', 'Santiago Bernabeu', 2),
	(3, 'Hanoi FC', '2006', 'Hang Day Stadium', 3),
	(4, 'Saigon United', '2015', 'Thong Nhat Stadium', 5),
	(5, 'Thép xanh Nam Định', '1979', 'Thiên Trường Stadium', 10);



-- BẢNG 2: COACHES (Huấn luyện viên)
INSERT INTO COACHES
VALUES
	(1, 'Pep Guardiola', 'Spanish', 15, 1),
	(2, 'Carlo Ancelotti', 'Italian', 25, 2),
	(3,   'Chu Đình Nghiêm', 'Vietnamese', 12, 3),
	(4,  'Alexandre Polking', 'German-Brazilian', 10, 4),
	(5, 'Park Hang-seo', 'Korean', 30, 5);


-- BẢNG 3: PLAYERS (Cầu thủ)
INSERT INTO PLAYERS
VALUES
	(1, 'Erling Haaland', 9, 'Forward', 450000000, 1),
	(2, 'Kevin De Bruyne', 17, 'Midfielder', 400000000, 1),
	(3, 'Nguyễn Quang Hải', 19,'Midfielder', 60000000 ,3 ),
	(4, 'Kylian Mbappe', 7, 'Forward', 500000000, 2),
	(5, 'Nguyễn Văn Quyết', 10, 'Forward', 55000000, 3);



-- BẢNG 4: MATCHES (Trận đấu)
INSERT INTO MATCHES
VALUES 
	(1, 1, 2, '2026-05-10 19:00', 'Etihad Stadium', 'Finished'),
	(2, 3, 4, '2026-05-12 18:30',  'Hang Day Stadium', 'Finished'),
	(3, 5, 1, '2026-05-15 20:00', 'Thien Truong Stadium', 'Scheduled'),
	(4, 2, 3, '2026-05-20 21:00', 'Santiago Bernabeu', 'Scheduled'),
	(5, 4, 5, '2026-05-25 17:00', 'Thong Nhat Stadium', 'Scheduled');



-- BẢNG 5: PLAYER_STATISTICS (Thống kê thi đấu)
INSERT INTO PLAYER_STATISTICS 
VALUES
	(1, 1, 1, 2, 1, 0, 9.5),
	(2, 4, 1, 1, 0, 1, 8.2),
	(3, 3, 2, 0, 2, 0, 8.5),
	(4, 5, 2, 3, 0, 0, 9.0),
	(5, 1, 4, 0, 0, 3, 5.0);



-- Câu 2 – UPDATE & DELETE (10 điểm)
SET sql_safe_updates = 0;
-- Viết câu lệnh tăng 15% lương cho các cầu thủ:
-- Có vị trí là Forward
-- Và có rating_score trung bình lớn hơn 8.0
UPDATE players p
INNER JOIN player_statistics ps
ON ps.player_id = p.player_id
SET salary = salary * 1.15
WHERE position = 'Forward' AND rating_score > 8;


-- Viết câu lệnh xóa các bản ghi trong player_statistics thỏa mãn:
-- Có số thẻ vàng lớn hơn 2
DELETE FROM player_statistics
WHERE yellow_cards > 2;



-- PHẦN 3: TRUY VẤN CƠ BẢN (15 ĐIỂM)

-- Câu 1 (5 điểm)
-- Liệt kê các thông tin cầu thủ gồm:
-- full_name
-- jersey_number
-- position
-- của những cầu thủ có mức lương lớn hơn 50.000.000 hoặc chơi ở vị trí Midfielder.
SELECT 
	full_name, 
    jersey_number,  
    position
FROM players
WHERE salary > 50000000 OR position = 'Midfielder';


-- Câu 2 (5 điểm)
-- Liệt kê các thông tin đội bóng gồm:
-- team_name
-- stadium
-- của những đội có thứ hạng từ 1 đến 5 và tên sân vận động bắt đầu bằng chữ “S”.
SELECT 
	team_name, 
	stadium
FROM teams
WHERE 
	ranking_position BETWEEN 1 AND 5 
	AND stadium LIKE 'S%';
    
    
-- Câu 3 (5 điểm)
-- Liệt kê các thông tin trận đấu gồm:
-- match_id
-- stadium
-- match_date
-- trong đó danh sách được sắp xếp theo ngày thi đấu mới nhất và chỉ hiển thị 3 trận ở trang thứ hai.
SELECT 
	match_id, 
	stadium, 
    match_date
FROM matches
ORDER BY match_date DESC 
LIMIT 3
OFFSET 3;



-- PHẦN 4: TRUY VẤN NÂNG CAO (15 ĐIỂM)
-- Câu 1 (5 điểm)
-- Liệt kê các thông tin cầu thủ gồm:
-- họ tên cầu thủ
-- tên đội bóng
-- số bàn thắng
-- số kiến tạo
-- với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
SELECT 
	full_name,
    team_name,
    goals, 
    assists
FROM teams t
INNER JOIN players p
ON p.team_id = t.team_id
INNER JOIN player_statistics ps
ON ps.player_id = p.player_id;



-- Câu 2 (5 điểm)
-- Liệt kê các thông tin đội bóng gồm:
-- tên đội bóng
-- tổng số bàn thắng của các cầu thủ thuộc đội đó
-- chỉ hiển thị những đội có tổng số bàn thắng lớn hơn 10.
SELECT 
	team_name, 	
    SUM(goals) AS total_goals
FROM player_statistics ps
INNER JOIN players p
ON p.player_id = ps.player_id
INNER JOIN teams t
ON t.team_id = p.team_id
GROUP BY t.team_id
HAVING total_goals > 10;



-- Câu 3 (5 điểm)
-- Liệt kê các thông tin cầu thủ gồm:
-- player_id
-- full_name
-- salary
-- của những cầu thủ có mức lương cao nhất trong toàn bộ hệ thống.
SELECT 
	player_id, 
    full_name, 
    salary
FROM players
WHERE salary = (	SELECT MAX(salary)
					FROM players
				);



-- PHẦN 5: INDEX & VIEW (10 ĐIỂM)

-- Câu 1 (5 điểm)
-- Tạo một chỉ mục trên bảng players dựa trên hai thông tin:
-- position
-- salary
-- nhằm phục vụ việc tối ưu truy vấn.
CREATE INDEX idx_position_salary
ON players(position, salary);



-- Câu 2 (5 điểm)
-- Tạo một khung nhìn dữ liệu hiển thị:
-- tên đội bóng
-- tổng số cầu thủ
-- tổng quỹ lương của đội bóng
-- trong đó không tính các cầu thủ có mức lương bằng 0.
CREATE VIEW vw_inf_team
AS SELECT 
	team_name, 
	COUNT(player_id) AS num_of_players, 
	SUM(salary) AS total_salary
FROM players p
INNER JOIN teams t
ON t.team_id = p.team_id
WHERE salary <> 0
GROUP BY p.team_id;



-- PHẦN 6: TRIGGER (10 ĐIỂM)

-- Câu 1 (5 điểm)
-- Viết một trigger sao cho khi thêm mới bản ghi vào bảng player_statistics mà:
-- goals > 10
-- thì hệ thống tự động tăng lương của cầu thủ tương ứng thêm 5%.
DELIMITER //
CREATE TRIGGER after_player_statistics_insert
AFTER INSERT ON player_statistics
FOR EACH ROW
BEGIN
	IF NEW.goals > 10 THEN
		UPDATE players
        SET salary = salary * 1.05
        WHERE player_id = NEW.player_id;
	END IF;
END //
DELIMITER ;

-- test case fault
INSERT INTO player_statistics(player_id, match_id, goals, assists, yellow_cards, rating_score)
VALUE (1, 1, 9, 0, 0, 3);

SELECT salary 
FROM players
WHERE player_id = 1;

-- test case true
INSERT INTO player_statistics(player_id, match_id, goals, assists, yellow_cards, rating_score)
VALUE (1, 1, 11, 0, 0, 3);

SELECT salary 
FROM players
WHERE player_id = 1;


-- Câu 2 (5 điểm)
-- Viết một trigger sao cho khi trạng thái của một trận đấu trong bảng matches được cập nhật sang Finished thì:
-- hệ thống tự động thêm 1 vào ranking_position cho đội thắng trận.


-- PHẦN 7: STORED PROCEDURE (10 ĐIỂM)

-- Câu 1 (5 điểm)
-- Viết một stored procedure nhận vào mã cầu thủ và trả về thông báo:
-- Excellent nếu số bàn thắng > 20
-- Good nếu số bàn thắng từ 10 đến 20
-- Average nếu số bàn thắng < 10
DELIMITER //
CREATE PROCEDURE noc_player(
	IN v_player_id INT,
    OUT message VARCHAR(100)
)
BEGIN
	DECLARE total_goal INT;
    SELECT SUM(goals) INTO total_goal
    FROM player_statistics
    WHERE player_id = v_player_id;
    
    IF total_goal > 20 THEN
		SET message = 'Excellent';
	ELSEIF total_goal BETWEEN 10 AND 20 THEN
		SET message = 'Good';
    ELSE 
		SET message = 'Average';
    END IF;
END //
DELIMITER ;

-- test case
SET @mes = '';
CALL noc_player(4, @mes);
SELECT @mes AS result;


-- Câu 2 (5 điểm)
-- Viết một stored procedure để thực hiện việc chuyển cầu thủ sang đội bóng mới, gồm các bước sau:
-- Bước 1: Bắt đầu transaction.
-- Bước 2: Cập nhật đội bóng mới cho cầu thủ trong bảng players.
-- Bước 3: Ghi log chuyển nhượng vào bảng mới tên transfer_history.
-- Bước 4: Nếu toàn bộ quá trình thành công thì commit, nếu xảy ra lỗi ở bất kỳ bước nào thì rollback 
CREATE TABLE transfer_history(
	transfer_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    FOREIGN KEY (player_id) REFERENCES PLAYERS(player_id),
    old_team INT,
    new_team INT,
    history_log DATETIME DEFAULT(CURRENT_TIMESTAMP())

);

DELIMITER //
CREATE PROCEDURE change_player(
	IN v_player_id INT,
    IN v_team_id INT, 
    OUT message VARCHAR(100)
)
BEGIN

	DECLARE player_count INT;
    DECLARE team_count INT;
    DECLARE team_old INT;
    
    SELECT team_id INTO team_old
    FROM players
    WHERE player_id = v_player_id;
    
    SELECT COUNT(*) INTO player_count
    FROM players
    WHERE player_id = v_player_id;
    
	SELECT COUNT(*) INTO team_count
    FROM teams
    WHERE team_id = v_team_id;
    
    IF player_count = 0 THEN 
		SET message = 'Player not found';
        ROLLBACK;
	ELSEIF team_count = 0 THEN
		SET message = 'Team not found';
		ROLLBACK;
	ELSEIF EXISTS (	SELECT 1
					FROM players
                    WHERE player_id = v_player_id AND team_id = v_team_id) THEN
		SET message = 'Player existed in this team';
        ROLLBACK;
	ELSE
		UPDATE players
        SET team_id = v_team_id
        WHERE player_id = v_player_id;
        
        INSERT INTO transfer_history(player_id, old_team, new_team)
        VALUE(v_player_id, team_old, v_team_id);
        
        SET message = 'Success';
        COMMIT;
	END IF;
END //
DELIMITER ; 

-- test case

CALL change_player(1, 2, @msg);
SELECT @msg;



