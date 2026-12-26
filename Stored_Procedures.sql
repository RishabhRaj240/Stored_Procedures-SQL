-- Stored Procedure

SELECT *
FROM Parks_and_Recreation.employee_salary
WHERE salary >= 50000;


CREATE PROCEDURE Parks_and_Recreation.large_salaries()
SELECT *
FROM Parks_and_Recreation.employee_salary
WHERE salary >= 50000;

CALL Parks_and_Recreation.large_salaries();


DROP PROCEDURE IF EXISTS Parks_and_Recreation.large_salaries3;

DELIMITER //
CREATE PROCEDURE Parks_and_Recreation.large_salaries3()
BEGIN
    SELECT *
    FROM Parks_and_Recreation.employee_salary
    WHERE salary >= 50000;
    SELECT *
    FROM Parks_and_Recreation.employee_salary
    WHERE salary >= 10000;
END
DELIMITER ;

CALL Parks_and_Recreation.large_salaries3();