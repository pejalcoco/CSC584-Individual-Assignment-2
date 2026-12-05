-- Database: StudentProfilesDB (JavaDB / Apache Derby)
-- Table structure for PROFILE

CREATE TABLE PROFILE (
    STUDENTID VARCHAR(20) NOT NULL PRIMARY KEY,
    NAME VARCHAR(100) NOT NULL,
    PROGRAMME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(100) NOT NULL,
    HOBBIES VARCHAR(150),
    INTRODUCTION VARCHAR(500)
);

INSERT INTO PROFILE (STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) VALUES 
('2023123456', 'Muhammad Faizal', 'CS240 - Bachelor of Information Technology', 'faizal@student.uitm.edu.my', 'Coding, Football', 'Final year IT student passionate about Java web development.'),
('2023654321', 'Nur Aina Sofea', 'CS230 - Bachelor of Computer Science', 'aina@student.uitm.edu.my', 'Reading, Photography', 'Enjoys building user-friendly web interfaces and database systems.'),
('2023987654', 'Ahmad Danial', 'CS251 - Bachelor of Netcentric Computing', 'danial@student.uitm.edu.my', 'Gaming, Coding', 'Interested in cloud computing, networking, and backend architecture.');
