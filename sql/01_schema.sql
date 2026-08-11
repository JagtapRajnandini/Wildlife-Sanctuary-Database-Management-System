CREATE DATABASE IF NOT EXISTS wildlife_sanctuary;

USE wildlife_sanctuary;


-- =========================================
-- SPECIES
-- =========================================

CREATE TABLE species (
    species_id INT NOT NULL,
    scientific_name VARCHAR(100) NOT NULL,
    common_name VARCHAR(100) NOT NULL,
    conservation_status VARCHAR(20) NOT NULL,
    diet_type VARCHAR(20) NOT NULL,

    PRIMARY KEY (species_id),
    UNIQUE (scientific_name),

    CHECK (
        conservation_status IN (
            'Stable',
            'Near Threatened',
            'Vulnerable',
            'Endangered',
            'Critically Endangered',
            'Extinct in the Wild',
            'Least Concern'
        )
    ),

    CHECK (
        diet_type IN (
            'Carnivore',
            'Herbivore',
            'Omnivore'
        )
    )
);


-- =========================================
-- HABITATS
-- =========================================

CREATE TABLE habitats (
    habitat_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    type VARCHAR(50) NOT NULL,
    size_sq_meters INT DEFAULT NULL,

    PRIMARY KEY (habitat_id),
    UNIQUE (name),

    CHECK (size_sq_meters > 0)
);


-- =========================================
-- STAFF
-- =========================================

CREATE TABLE staff (
    staff_id INT NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,

    PRIMARY KEY (staff_id),

    INDEX idx_staff_role (role),

    CHECK (
        role IN (
            'Veterinarian',
            'Keeper',
            'Researcher',
            'Senior Keeper',
            'Manager',
            'Administrator'
        )
    )
);


-- =========================================
-- FOOD ITEMS
-- =========================================

CREATE TABLE food_items (
    food_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,

    PRIMARY KEY (food_id),
    UNIQUE (name),

    CHECK (
        category IN (
            'Meat',
            'Plant',
            'Grains',
            'Fruit',
            'Insects',
            'Other'
        )
    )
);


-- =========================================
-- ANIMALS
-- =========================================

CREATE TABLE animals (
    animal_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    date_of_birth DATE DEFAULT NULL,
    gender CHAR(1) NOT NULL,
    species_id INT NOT NULL,
    habitat_id INT DEFAULT NULL,

    PRIMARY KEY (animal_id),

    INDEX (species_id),
    INDEX (habitat_id),

    FOREIGN KEY (species_id)
        REFERENCES species (species_id),

    FOREIGN KEY (habitat_id)
        REFERENCES habitats (habitat_id),

    CHECK (gender IN ('M', 'F'))
);


-- =========================================
-- CONSERVATION PROGRAMS
-- =========================================

CREATE TABLE conservation_programs (
    program_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    objective VARCHAR(100) NOT NULL,
    lead_researcher_id INT DEFAULT NULL,
    start_date DATE NOT NULL,

    PRIMARY KEY (program_id),
    UNIQUE (name),

    INDEX (lead_researcher_id),

    FOREIGN KEY (lead_researcher_id)
        REFERENCES staff (staff_id)
        ON DELETE SET NULL
);


-- =========================================
-- FEEDING LOG
-- =========================================

CREATE TABLE feeding_log (
    log_id INT NOT NULL,
    animal_id INT NOT NULL,
    keeper_id INT NOT NULL,
    food_id INT NOT NULL,
    feeding_datetime TIMESTAMP NOT NULL,
    quantity_kg INT NOT NULL,

    PRIMARY KEY (log_id),

    INDEX (animal_id),
    INDEX (keeper_id),
    INDEX (food_id),

    FOREIGN KEY (animal_id)
        REFERENCES animals (animal_id)
        ON DELETE CASCADE,

    FOREIGN KEY (keeper_id)
        REFERENCES staff (staff_id)
        ON DELETE RESTRICT,

    FOREIGN KEY (food_id)
        REFERENCES food_items (food_id)
        ON DELETE RESTRICT,

    CHECK (quantity_kg > 0)
);


-- =========================================
-- HEALTH RECORDS
-- =========================================

CREATE TABLE health_records (
    record_id INT NOT NULL,
    animal_id INT NOT NULL,
    vet_id INT NOT NULL,
    checkup_date DATE NOT NULL,
    diagnosis VARCHAR(200) DEFAULT NULL,
    treatment VARCHAR(200) DEFAULT NULL,

    PRIMARY KEY (record_id),

    INDEX (animal_id),
    INDEX (vet_id),

    FOREIGN KEY (animal_id)
        REFERENCES animals (animal_id)
        ON DELETE CASCADE,

    FOREIGN KEY (vet_id)
        REFERENCES staff (staff_id)
);


-- =========================================
-- PROGRAM ANIMALS
-- Junction table for the many-to-many
-- relationship between programs and animals
-- =========================================

CREATE TABLE program_animals (
    program_id INT NOT NULL,
    animal_id INT NOT NULL,

    PRIMARY KEY (program_id, animal_id),

    INDEX (animal_id),

    FOREIGN KEY (program_id)
        REFERENCES conservation_programs (program_id)
        ON DELETE CASCADE,

    FOREIGN KEY (animal_id)
        REFERENCES animals (animal_id)
        ON DELETE CASCADE
);