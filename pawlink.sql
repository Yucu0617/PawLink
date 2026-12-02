CREATE DATABASE IF NOT EXISTS pawlink CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pawlink;

CREATE TABLE Members (
 member_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE, password_hash VARCHAR(255) NOT NULL,
 phone VARCHAR(25), address VARCHAR(255), created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE Pets (
 pet_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(60) NOT NULL, species VARCHAR(30) NOT NULL,
 breed VARCHAR(60), sex ENUM('公','母','未知') DEFAULT '未知', birth_date DATE,
 weight_kg DECIMAL(5,2), health_status TEXT, description TEXT, photo_url VARCHAR(255),
 status ENUM('待認養','申請中','已認養','暫停') NOT NULL DEFAULT '待認養',
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE Applications (
 application_id INT AUTO_INCREMENT PRIMARY KEY, member_id INT NOT NULL, pet_id INT NOT NULL,
 application_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, status ENUM('待審核','審核中','核准','拒絕','取消') NOT NULL DEFAULT '待審核',
 message TEXT, reviewer_note TEXT,
 CONSTRAINT fk_app_member FOREIGN KEY(member_id) REFERENCES Members(member_id),
 CONSTRAINT fk_app_pet FOREIGN KEY(pet_id) REFERENCES Pets(pet_id)
) ENGINE=InnoDB;

CREATE TABLE Appointments (
 appointment_id INT AUTO_INCREMENT PRIMARY KEY, application_id INT NOT NULL,
 appointment_datetime DATETIME NOT NULL, location VARCHAR(255) NOT NULL, status ENUM('待確認','已確認','完成','取消') DEFAULT '待確認', note TEXT,
 CONSTRAINT fk_visit_app FOREIGN KEY(application_id) REFERENCES Applications(application_id)
) ENGINE=InnoDB;

CREATE TABLE AdoptionRecords (
 record_id INT AUTO_INCREMENT PRIMARY KEY, application_id INT NOT NULL UNIQUE, adoption_date DATE NOT NULL,
 contract_note TEXT, followup_date DATE,
 CONSTRAINT fk_record_app FOREIGN KEY(application_id) REFERENCES Applications(application_id)
) ENGINE=InnoDB;

CREATE INDEX idx_pets_status ON Pets(status);
CREATE INDEX idx_apps_member ON Applications(member_id);
CREATE INDEX idx_apps_pet_status ON Applications(pet_id,status);
CREATE INDEX idx_visit_time ON Appointments(appointment_datetime);

-- 範例查詢：目前待認養寵物
SELECT pet_id,name,species,breed,status FROM Pets WHERE status='待認養';
-- 範例查詢：會員申請進度
SELECT a.application_id,p.name,a.application_date,a.status FROM Applications a JOIN Pets p ON a.pet_id=p.pet_id WHERE a.member_id=1;
-- 範例查詢：認養紀錄
SELECT r.record_id,m.name AS adopter,p.name AS pet_name,r.adoption_date FROM AdoptionRecords r JOIN Applications a ON r.application_id=a.application_id JOIN Members m ON a.member_id=m.member_id JOIN Pets p ON a.pet_id=p.pet_id;
