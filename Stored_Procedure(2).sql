
DELIMITER //
DROP PROCEDURE IF EXISTS `Parks_and_Recreation`.`new procedure`//
/* Add or remove procedure IN/OUT/INOUT parameters as needed. */
CREATE PROCEDURE `Parks_and_Recreation`.`new procedure`(IN arg1 INTEGER, OUT arg2 INTEGER)
SQL SECURITY DEFINER
NOT DETERMINISTIC
BEGIN
    SELECT *
    FROM Parks_and_Recreation.employee_salary
    WHERE salary >= 50000;
    SELECT *
    FROM Parks_and_Recreation.employee_salary
    WHERE salary >= 10000;
END
DELIMITER ;

CALL `Parks_and_Recreation`.`new procedure`(1, @arg2);
SELECT @arg2;