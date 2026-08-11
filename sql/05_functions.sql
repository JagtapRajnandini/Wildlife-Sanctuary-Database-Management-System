USE wildlife_sanctuary;


-- =========================================
-- GET ANIMAL AGE
-- =========================================

DELIMITER //

CREATE FUNCTION GetAnimalAge(
    in_animal_id INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE dob DATE;

    SELECT date_of_birth
    INTO dob
    FROM animals
    WHERE animal_id = in_animal_id;

    RETURN TIMESTAMPDIFF(
        YEAR,
        dob,
        CURDATE()
    );
END //

DELIMITER ;


-- =========================================
-- GET TOTAL FOOD FOR ANIMAL
-- =========================================

DELIMITER //

CREATE FUNCTION GetTotalFoodForAnimal(
    in_animal_id INT
)
RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
    DECLARE total_food DECIMAL(10, 2);

    SELECT COALESCE(SUM(quantity_kg), 0)
    INTO total_food
    FROM feeding_log
    WHERE animal_id = in_animal_id;

    RETURN total_food;
END //

DELIMITER ;