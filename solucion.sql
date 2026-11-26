USE employees_db;

/*
========================================
 Ejercicio 1: Dar de baja a un empleado
========================================
*/

-- Procedimiento p_end_contract

DELIMITER //
CREATE OR REPLACE PROCEDURE p_end_contract (
	IN p_employee_id INT,
   IN p_end_date DATE
)
BEGIN
	DECLARE v_old_end_date DATE DEFAULT NULL;
   DECLARE v_boss_id INT DEFAULT NULL;
   
   DECLARE EXIT HANDLER FOR SQLEXCEPTION
   BEGIN
   	ROLLBACK;
      RESIGNAL;
   END;
   
   START TRANSACTION;
   
	IF p_employee_id NOT IN (SELECT employee_id FROM employees) THEN
   	SIGNAL SQLSTATE '45000'
      	SET MESSAGE_TEXT = 'El empleado no existe';
   END IF;
   
   SELECT end_date, boss_id INTO v_old_end_date, v_boss_id
   FROM employees WHERE employee_id = p_employee_id;
   

   IF v_old_end_date IS NOT NULL 
   		AND v_old_end_date < CURDATE() THEN
      
   	SIGNAL SQLSTATE '45000'
      	SET MESSAGE_TEXT = 'El contrato ya estaba terminado.';
   END IF;
   
   
   
   UPDATE employees
   SET end_date = p_end_date
   WHERE employee_id = p_employee_id;
      
   UPDATE employees
   SET boss_id = v_boss_id
   WHERE boss_id = p_employee_id;
   
   COMMIT;
END //
DELIMITER ;


-- Función f_num_subordinates
DELIMITER //
CREATE OR REPLACE FUNCTION f_num_subordinates (
	employee_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
	DECLARE v_num_subordinates INT DEFAULT 0;
   
   SELECT COUNT(*) INTO v_num_subordinates
   FROM employees
   WHERE boss_id = employee_id
   		AND start_date < NOW()
         AND (end_date IS NULL OR NOW() < end_date);
   
   RETURN v_num_subordinates;
END //
DELIMITER ;



/*
====================================================
 Ejercicio 2: Subir los salarios de un departamento
====================================================
*/

-- Procedimiento p_raise_department_salaries

DELIMITER //
CREATE OR REPLACE PROCEDURE p_raise_department_salaries (
	IN p_department_id INT,
   p_percentage DOUBLE
)
BEGIN

END //
DELIMITER ;


-- Función f_seniority





