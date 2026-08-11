USE wildlife_sanctuary;


-- =========================================
-- GET AVERAGE AGE PER HABITAT
-- =========================================

DELIMITER //

CREATE PROCEDURE GetAverageAgePerHabitat()
BEGIN
    SELECT
        h.habitat_id,
        h.name AS habitat_name,
        h.type AS habitat_type,
        AVG(
            TIMESTAMPDIFF(
                YEAR,
                a.date_of_birth,
                CURDATE()
            )
        ) AS average_age_in_years
    FROM habitats AS h
    LEFT JOIN animals AS a
        ON h.habitat_id = a.habitat_id
    GROUP BY
        h.habitat_id,
        h.name,
        h.type;
END //

DELIMITER ;


-- =========================================
-- UPDATE ANIMAL HABITAT
-- =========================================

DELIMITER //

CREATE PROCEDURE UpdateAnimalHabitat(
    IN in_animal_id INT,
    IN in_new_habitat_id INT
)
BEGIN
    UPDATE animals
    SET habitat_id = in_new_habitat_id
    WHERE animal_id = in_animal_id;
END //

DELIMITER ;