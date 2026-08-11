USE wildlife_sanctuary;


-- =========================================
-- SPECIES DATA
-- =========================================

INSERT INTO species (
    species_id,
    scientific_name,
    common_name,
    conservation_status,
    diet_type
) VALUES
    (1, 'Panthera tigris tigris', 'Bengal Tiger', 'Endangered', 'Carnivore'),
    (2, 'Elephas maximus indicus', 'Indian Elephant', 'Endangered', 'Herbivore'),
    (3, 'Pavo cristatus', 'Indian Peafowl', 'Stable', 'Omnivore'),
    (4, 'Ophiophagus hannah', 'King Cobra', 'Vulnerable', 'Carnivore'),
    (5, 'Rhinoceros unicornis', 'Indian Rhinoceros', 'Vulnerable', 'Herbivore'),
    (6, 'Panthera pardus fusca', 'Indian Leopard', 'Vulnerable', 'Carnivore'),
    (7, 'Melursus ursinus', 'Sloth Bear', 'Vulnerable', 'Omnivore'),
    (8, 'Antilope cervicapra', 'Blackbuck', 'Stable', 'Herbivore'),
    (101, 'Ailurus fulgens', 'Red Panda', 'Endangered', 'Herbivore');


-- =========================================
-- HABITAT DATA
-- =========================================

INSERT INTO habitats (
    habitat_id,
    name,
    type,
    size_sq_meters
) VALUES
    (1, 'Sunderbans Tiger Reserve', 'Mangrove Forest', 75000),
    (2, 'Kaziranga Grasslands', 'Grassland', 60000),
    (3, 'Mughal Garden Aviary', 'Aviary', 5000),
    (4, 'Western Ghats Reptile House', 'Enclosure', 1500),
    (5, 'Sanjay Gandhi National Park', 'Deciduous Forest', 40000),
    (6, 'Blackbuck National Park', 'Grassland', 35000),
    (7, 'Daroji Bear Sanctuary', 'Scrub Forest', 20000),
    (201, 'Himalayan Forest', 'Temperate Forest', 15000);


-- =========================================
-- STAFF DATA
-- =========================================

INSERT INTO staff (
    staff_id,
    first_name,
    last_name,
    role,
    hire_date
) VALUES
    (1, 'Dr. Priya', 'Sharma', 'Keeper', '2021-07-20'),
    (2, 'Rohan', 'Gupta', 'Keeper', '2022-04-01'),
    (3, 'Meera', 'Reddy', 'Keeper', '2023-02-15'),
    (4, 'Dr. Arjun', 'Varma', 'Researcher', '2020-12-01'),
    (5, 'Vikram', 'Singh', 'Senior Keeper', '2019-06-10'),
    (6, 'Dr. Aisha', 'Khan', 'Veterinarian', '2022-09-05'),
    (7, 'Karan', 'Malhotra', 'Keeper', '2023-05-10'),
    (8, 'Sunita', 'Patel', 'Researcher', '2022-11-20'),
    (301, 'Arjun', 'Gupta', 'Keeper', '2023-01-15');


-- =========================================
-- FOOD ITEM DATA
-- =========================================

INSERT INTO food_items (
    food_id,
    name,
    category
) VALUES
    (1, 'Venison (Deer Meat)', 'Meat'),
    (2, 'Sugarcane', 'Plant'),
    (3, 'Grains and Seeds', 'Grains'),
    (4, 'Live Rats', 'Meat'),
    (5, 'Bananas', 'Fruit'),
    (6, 'Bamboo Shoots', 'Plant'),
    (7, 'Termites and Ants', 'Insects'),
    (8, 'Fresh Grass', 'Plant'),
    (9, 'Honey', 'Other');


-- =========================================
-- ANIMAL DATA
-- =========================================

INSERT INTO animals (
    animal_id,
    name,
    date_of_birth,
    gender,
    species_id,
    habitat_id
) VALUES
    (1, 'Raja', '2019-03-15', 'M', 1, 3),
    (2, 'Rani', '2020-05-20', 'F', 1, 3),
    (3, 'Ganesh', '2015-08-30', 'M', 2, 2),
    (4, 'Mayur', '2022-11-10', 'M', 3, 3),
    (5, 'Naga', '2021-06-05', 'M', 4, 4),
    (6, 'Bhim', '2017-04-25', 'M', 5, 2),
    (7, 'Mowgli', '2020-02-10', 'M', 6, 5),
    (8, 'Bagheera', '2019-09-18', 'F', 6, 5),
    (9, 'Baloo', '2018-07-22', 'M', 7, 7),
    (10, 'Krishna', '2021-10-01', 'M', 8, 6),
    (11, 'Leela', '2022-04-12', 'F', 8, 6),
    (12, 'Jamun', '2020-08-01', 'M', 7, 7),
    (13, 'Neela', '2023-01-20', 'F', 3, 3),
    (14, 'Kaa', '2022-03-14', 'F', 4, 4),
    (15, 'Champa', '2010-10-02', 'F', 2, 2),
    (401, 'Rusty', '2022-05-10', 'M', 101, 201);


-- =========================================
-- CONSERVATION PROGRAM DATA
-- =========================================

INSERT INTO conservation_programs (
    program_id,
    name,
    objective,
    lead_researcher_id,
    start_date
) VALUES
    (1, 'Project Tiger Revival', 'Boost tiger population', 4, '2021-02-01'),
    (2, 'Rhino Conservation Project', 'Protect rhino habitats', 4, '2022-05-10'),
    (3, 'Leopard Co-existence Study', 'Reduce human-leopard conflict', 8, '2023-01-15'),
    (4, 'Sloth Bear Behavior Study', 'Understand diet and habitat', 8, '2023-03-01');


-- =========================================
-- FEEDING LOG DATA
-- =========================================

INSERT INTO feeding_log (
    log_id,
    animal_id,
    keeper_id,
    food_id,
    feeding_datetime,
    quantity_kg
) VALUES
    (1, 1, 2, 1, '2024-06-15 03:30:00', 3),
    (2, 3, 3, 2, '2024-06-15 04:30:00', 11),
    (3, 4, 2, 3, '2024-06-15 05:00:00', 1),
    (4, 5, 5, 4, '2024-06-15 05:30:00', 1),
    (5, 6, 3, 6, '2024-06-15 04:45:00', 33),
    (6, 7, 7, 1, '2024-06-15 08:30:00', 7),
    (7, 9, 7, 7, '2024-06-15 09:00:00', 2),
    (8, 10, 3, 8, '2024-06-15 09:30:00', 4),
    (9, 9, 7, 9, '2024-06-15 10:30:00', 1),
    (10, 3, 3, 5, '2024-06-15 11:00:00', 11),
    (11, 11, 3, 8, '2024-06-16 09:30:00', 3),
    (12, 12, 7, 7, '2024-06-16 09:00:00', 3),
    (13, 13, 2, 3, '2024-06-16 05:00:00', 1),
    (14, 14, 5, 4, '2024-06-16 05:30:00', 1),
    (15, 15, 3, 2, '2024-06-16 04:30:00', 50),
    (16, 2, 2, 1, '2024-06-16 03:35:00', 11),
    (17, 8, 7, 1, '2024-06-16 08:35:00', 6),
    (18, 401, 3, 3, '2024-06-16 06:00:00', 2),
    (19, 1, 2, 1, '2024-06-16 03:35:00', 11),
    (20, 3, 3, 5, '2024-06-16 11:00:00', 17),
    (21, 9, 7, 7, '2024-06-16 09:05:00', 3);


-- =========================================
-- HEALTH RECORD DATA
-- =========================================

INSERT INTO health_records (
    record_id,
    animal_id,
    vet_id,
    checkup_date,
    diagnosis,
    treatment
) VALUES
    (1, 1, 1, '2024-03-20', 'Thorn lodged in paw', 'Removed thorn, applied antiseptic'),
    (2, 3, 1, '2024-04-10', 'Annual Vaccination', 'All vaccines administered'),
    (3, 2, 1, '2024-05-05', 'Pregnancy Check', 'Confirmed pregnant'),
    (4, 6, 1, '2024-06-01', 'Skin infection', 'Medicated mud bath'),
    (5, 7, 6, '2024-06-10', 'Routine Checkup', 'Healthy, good weight'),
    (6, 9, 6, '2024-06-12', 'Dental Check', 'Minor tooth decay'),
    (7, 10, 1, '2024-06-14', 'Horn Check', 'No injuries'),
    (8, 2, 1, '2024-06-18', 'Birthing Watch', 'Monitoring, mother is healthy'),
    (9, 11, 6, '2024-06-19', 'Newborn checkup', 'Healthy fawn'),
    (10, 13, 6, '2024-06-20', 'Wing inspection', 'Slight sprain, isolated for rest'),
    (11, 15, 1, '2024-06-21', 'Tusk check', 'No issues, routine filing'),
    (12, 12, 6, '2024-06-22', 'Routine Checkup', 'Healthy');


-- =========================================
-- PROGRAM-ANIMAL RELATIONSHIPS
-- =========================================

INSERT INTO program_animals (
    program_id,
    animal_id
) VALUES
    (1, 1),
    (1, 2),
    (2, 6),
    (3, 7),
    (3, 8),
    (4, 9),
    (4, 12);