CREATE DATABASE wasteanalysis;
USE wasteanalysis;
SELECT DATABASE();
SHOW TABLES;
CREATE TABLE wasteanalysiscustomers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Customer_Type VARCHAR(20),
    Area_ID VARCHAR(10),
    Signup_Date DATE
);
SELECT MIN(Pickup_ID), MAX(Pickup_ID)
FROM wasteanalysispickups;
SELECT *
FROM wasteanalysispickups
ORDER BY Pickup_ID DESC
LIMIT 10;
USE wasteanalysis;

SHOW TABLES;
DESCRIBE wasteanalysiscustomers;
DESCRIBE wasteanalysisdrivers;
DESCRIBE wasteanalysisvehicles;
DESCRIBE wasteanalysisareas;
DESCRIBE wasteanalysiswastetypes;
DESCRIBE wasteanalysispickups;

SET GLOBAL local_infile = 0;
SHOW GLOBAL VARIABLES LIKE 'local_infile';