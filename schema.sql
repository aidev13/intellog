DROP DATABASE IF EXISTS notes_db;
CREATE DATABASE notes_db;

USE notes_db;

-- noteID and techID are foreign key colonms
CREATE TABLE tech (
    id INT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    tech_role VARCHAR(50),
    -- notesID INT,
    PRIMARY KEY (id)
);

CREATE TABLE notes (
    id INT NOT NULL AUTO_INCREMENT,
    note_decription VARCHAR(500),
    -- note_date DATE,
    rma_case_number INT,
    -- techID INT,
    PRIMARY KEY (id)
);

INSERT INTO tech (first_name, last_name, tech_role)
VALUES 
("David", "Liebherr", "Senior Service Tech"),
("Matt", "Kaluzne", "Foreman"),
("Matt", "Tucker", "Install"),
("Clayton", "Bickler", "Install"),
("Matt", "G", "Install")
;

INSERT INTO notes (note_decription, rma_case_number)
VALUES ("This is a note", 0);

-- SELECT * FROM notes;

UPDATE tech
SET tech_role = "Service"
WHERE id = 4;

DELETE FROM tech
WHERE id = 5;

SELECT * FROM tech;

SELECT COUNT(tech_role) FROM tech WHERE tech_role ="Install";