USE wildlife_sanctuary;

-- =========================================================
-- BASIC RETRIEVAL (Menu Item 1 from Main.java)
-- =========================================================
-- 1. Get all Species
SELECT * FROM species;

-- 2. Get all Habitats
SELECT * FROM habitats;

-- 3. Get all Staff
SELECT * FROM staff;

-- 4. Get all Animals
SELECT * FROM animals;

-- 5. Get all Health Records
SELECT * FROM health_records;

-- 6. Get all Food Items
SELECT * FROM food_items;

-- 7. Get all Feeding Logs
SELECT * FROM feeding_log;

-- 8. Get all Conservation Programs
SELECT * FROM conservation_programs;

-- 9. Get all Program Animals
SELECT * FROM program_animals;


-- =========================================================
-- VIEWS (Menu Item 1 from DatabaseManager.java)
-- =========================================================
-- 10. Get Researcher View Data
SELECT * FROM researcher_view;

-- 11. Get Vet View Data
SELECT * FROM vet_view;

-- 12. Get Keeper View Data
SELECT * FROM keeper_view;


-- =========================================================
-- FILTERING & SORTING
-- =========================================================
-- 13. Get list of staff members who are Vets
SELECT staff_id, CONCAT(first_name, ' ', last_name) AS vet_name 
FROM staff 
WHERE UPPER(role) = 'VETERINARIAN' 
ORDER BY vet_name;

-- 14. Get Animals Born After a Specific Year (Menu Item 5)
SELECT name, YEAR(date_of_birth) AS birth_year 
FROM animals 
WHERE YEAR(date_of_birth) > 2020;

-- 15. Get Top N Habitats by Size (Menu Item 6)
SELECT * FROM habitats 
ORDER BY size_sq_meters DESC 
LIMIT 3;

-- 16. Get Animals by Exact Species Name (Menu Item 16)
SELECT a.* FROM animals a 
JOIN species s ON a.species_id = s.species_id 
WHERE s.common_name = 'Bengal Tiger';

-- 17. Get Feeding Log by Specific Keeper (Menu Item 17)
SELECT * FROM feeding_log 
WHERE keeper_id = 2;

-- 18. Get Staff by Role (Menu Item 19)
SELECT * FROM staff 
WHERE role = 'Keeper';

-- 19. Get Vet of Most Recent Checkup (Menu Item 22)
SELECT s.first_name, s.last_name, hr.checkup_date 
FROM health_records hr 
JOIN staff s ON hr.vet_id = s.staff_id 
ORDER BY hr.checkup_date DESC 
LIMIT 1;

-- 20. Get Animals Without Health Record (Menu Item 15)
SELECT a.* FROM animals a 
LEFT JOIN health_records hr ON a.animal_id = hr.animal_id 
WHERE hr.record_id IS NULL;


-- =========================================================
-- JOINS
-- =========================================================
-- 21. Get Animals With Species Name (Menu Item 7)
SELECT a.animal_id, a.name, a.date_of_birth, a.gender, s.common_name 
FROM animals a 
JOIN species s ON a.species_id = s.species_id;

-- 22. Get Animal Habitat Details (Menu Item 8)
SELECT a.name AS animal_name, h.name AS habitat_name, h.type AS habitat_type 
FROM animals a 
JOIN habitats h ON a.habitat_id = h.habitat_id;

-- 23. Get Feeding Logs Details (Menu Item 9)
SELECT fl.log_id, a.name AS animal_name, fi.name AS food_name, fl.feeding_datetime, fl.quantity_kg 
FROM feeding_log fl 
JOIN animals a ON fl.animal_id = a.animal_id 
JOIN food_items fi ON fl.food_id = fi.food_id;

-- 24. Get Health Record Details (Menu Item 10)
SELECT a.name AS animal_name, hr.diagnosis, s.first_name AS staff_first_name, 
       s.last_name AS staff_last_name, s.role AS staff_role, hr.checkup_date 
FROM health_records hr 
JOIN animals a ON hr.animal_id = a.animal_id 
LEFT JOIN staff s ON hr.vet_id = s.staff_id;

-- 25. Get Conservation Program Details (Menu Item 23)
SELECT cp.name AS program_name, s.common_name AS species, st.first_name AS lead_researcher 
FROM conservation_programs cp 
JOIN staff st ON cp.lead_researcher_id = st.staff_id 
LEFT JOIN program_animals pa ON cp.program_id = pa.program_id 
LEFT JOIN animals a ON pa.animal_id = a.animal_id 
LEFT JOIN species s ON a.species_id = s.species_id;


-- =========================================================
-- AGGREGATIONS & GROUP BY
-- =========================================================
-- 26. Count Animals By Species (Menu Item 11)
SELECT s.common_name, COUNT(a.animal_id) AS animal_count 
FROM species s 
LEFT JOIN animals a ON s.species_id = a.species_id 
GROUP BY s.species_id, s.common_name;

-- 27. Get Total Food Per Food ID (Menu Item 12)
SELECT food_id, SUM(quantity_kg) AS total_quantity 
FROM feeding_log 
GROUP BY food_id;

-- 28. Count Checkups Per Vet (Menu Item 13)
SELECT s.first_name, s.last_name, COUNT(hr.record_id) AS total_checkups 
FROM staff s 
LEFT JOIN health_records hr ON s.staff_id = hr.vet_id 
WHERE s.role = 'Veterinarian' 
GROUP BY s.staff_id, s.first_name, s.last_name;

-- 29. Get Staff With Highest Feeding (Menu Item 14)
SELECT s.first_name, s.last_name, SUM(fl.quantity_kg) AS total_fed 
FROM feeding_log fl 
JOIN staff s ON fl.keeper_id = s.staff_id 
WHERE s.role = 'Keeper' 
GROUP BY s.staff_id, s.first_name, s.last_name 
ORDER BY total_fed DESC 
LIMIT 1;

-- 30. Count Animals By Gender (Menu Item 20)
SELECT gender, COUNT(*) AS count 
FROM animals 
GROUP BY gender;

-- 31. Get Weekly Feeding Frequency (Menu Item 21)
SELECT a.animal_id, a.name, COUNT(fl.log_id) AS total_feedings_last_7_days, 
       COUNT(fl.log_id) / 7.0 AS avg_feedings_per_day 
FROM animals a 
LEFT JOIN feeding_log fl ON a.animal_id = fl.animal_id 
      AND fl.feeding_datetime >= DATE_SUB(NOW(), INTERVAL 7 DAY) 
GROUP BY a.animal_id, a.name;

-- 32. Get Animal Count Per Program (Menu Item 29)
SELECT cp.name, COUNT(pa.animal_id) AS animal_count 
FROM conservation_programs cp 
LEFT JOIN program_animals pa ON cp.program_id = pa.program_id 
GROUP BY cp.program_id, cp.name;