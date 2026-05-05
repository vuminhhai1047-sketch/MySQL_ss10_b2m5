


create database b5;
use b5;


CREATE TABLE Records_North (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(100),
    Date DATE
);

CREATE TABLE Records_South (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(100),
    Date DATE
);



INSERT INTO Records_North VALUES 
(1, 'Nguyen Van A', 'Flu', '2026-04-28');

INSERT INTO Records_South VALUES 
(1, 'Le Thi B', 'Cold', '2026-04-28');




CREATE VIEW National_Record_View AS
SELECT 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'South' AS Branch_Name
FROM Records_South;



SELECT * FROM National_Record_View;







