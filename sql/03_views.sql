USE wildlife_sanctuary;


-- =========================================
-- KEEPER VIEW
-- Shows animals, their species, and habitat
-- =========================================

CREATE VIEW keeper_view AS
SELECT
    a.animal_id,
    a.name AS animal_name,
    s.common_name AS species,
    h.name AS habitat
FROM animals AS a
JOIN species AS s
    ON a.species_id = s.species_id
JOIN habitats AS h
    ON a.habitat_id = h.habitat_id
ORDER BY a.animal_id;


-- =========================================
-- RESEARCHER VIEW
-- Shows animals associated with
-- conservation programs
-- =========================================

CREATE VIEW researcher_view AS
SELECT
    a.name AS name,
    s.common_name AS common_name,
    cp.name AS program_name,
    cp.start_date AS start_date
FROM animals AS a
JOIN species AS s
    ON s.species_id = a.species_id
JOIN program_animals AS pa
    ON a.animal_id = pa.animal_id
JOIN conservation_programs AS cp
    ON pa.program_id = cp.program_id;


-- =========================================
-- VETERINARIAN VIEW
-- Shows animal health records
-- and the responsible veterinarian
-- =========================================

CREATE VIEW vet_view AS
SELECT
    a.name AS animal_name,
    hr.diagnosis,
    hr.treatment,
    hr.checkup_date,
    CONCAT(s.first_name, ' ', s.last_name) AS vet_name
FROM animals AS a
JOIN health_records AS hr
    ON a.animal_id = hr.animal_id
JOIN staff AS s
    ON hr.vet_id = s.staff_id;