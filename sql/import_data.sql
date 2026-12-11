USE lullwater;

CREATE TABLE checklists (
    checklist_id VARCHAR(16) PRIMARY KEY,
    locality_name VARCHAR(128) NOT NULL,
    latitude DECIMAL(9,7) NOT NULL,
    longitude DECIMAL(10,7) NOT NULL,
    observation_date DATE NOT NULL,
    start_time TIME,
    observer_id VARCHAR(16) NOT NULL,
    observation_type VARCHAR(16) NOT NULL,
    duration_min SMALLINT UNSIGNED,
    effort_distance_km DECIMAL(6,3),
    num_observers SMALLINT UNSIGNED,
    all_species_reported TINYINT UNSIGNED NOT NULL,
    group_id VARCHAR(16)
);

CREATE TABLE checklist_species (
    observation_id VARCHAR(128) PRIMARY KEY,
    category VARCHAR(32) NOT NULL,
    common_name VARCHAR(128) NOT NULL,
    observation_count VARCHAR(16),
    checklist_id VARCHAR(16) NOT NULL,
    approved TINYINT UNSIGNED
);

LOAD DATA LOCAL INFILE 'data/DeKalb_Checklists.txt'
INTO TABLE checklists
FIELDS TERMINATED BY '\t' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    @skip,                 -- 01 LAST EDITED DATE
    @skip,                 -- 02 COUNTRY
    @skip,                 -- 03 COUNTRY CODE
    @skip,                 -- 04 STATE
    @skip,                 -- 05 STATE CODE
    @skip,                 -- 06 COUNTY
    @skip,                 -- 07 COUNTY CODE
    @skip,                 -- 08 IBA CODE
    @skip,                 -- 09 BCR CODE
    @skip,                 -- 10 USFWS CODE
    @skip,                 -- 11 ATLAS BLOCK
    locality_name,         -- 12 LOCALITY
    @skip,                 -- 13 LOCALITY ID
    @skip,                 -- 14 LOCALITY TYPE
    latitude,              -- 15 LATITUDE
    longitude,             -- 16 LONGITUDE
    observation_date,      -- 17 OBSERVATION DATE
    @start_time,           -- 18 TIME OBSERVATIONS STARTED
    observer_id,           -- 19 OBSERVER ID
    @skip,                 -- 20 OBSERVER ORCID ID
    checklist_id,          -- 21 SAMPLING EVENT IDENTIFIER
    observation_type,      -- 22 OBSERVATION TYPE
    @skip,                 -- 23 PROTOCOL NAME
    @skip,                 -- 24 PROTOCOL CODE
    @skip,                 -- 25 PROJECT NAMES
    @skip,                 -- 26 PROJECT IDENTIFIERS
    @duration_min,         -- 27 DURATION MINUTES
    @effort_distance_km,   -- 28 EFFORT DISTANCE KM
    @skip,                 -- 29 EFFORT AREA HA
    @num_observers,        -- 30 NUMBER OBSERVERS
    all_species_reported,  -- 31 ALL SPECIES REPORTED
    @group_id,             -- 32 GROUP IDENTIFIER
    @skip,                 -- 33 CHECKLIST COMMENTS
    @skip                  -- 34 Empty field from trailing tab
)
SET
    start_time         = NULLIF(@start_time, ''),
    duration_min       = NULLIF(@duration_min, ''),
    effort_distance_km = NULLIF(@effort_distance_km, ''),
    num_observers      = NULLIF(@num_observers, ''),
    group_id           = NULLIF(@group_id, '');

SHOW WARNINGS LIMIT 20;

SELECT
    COUNT(*) AS checklist_rows,
    MIN(observation_date) AS first_observation_date,
    MAX(observation_date) AS last_observation_date
FROM checklists;

LOAD DATA LOCAL INFILE 'data/DeKalb_Checklist_Species.txt'
INTO TABLE checklist_species
FIELDS TERMINATED BY '\t' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    observation_id,       -- 01 GLOBAL UNIQUE IDENTIFIER
    @skip,                -- 02 LAST EDITED DATE
    @skip,                -- 03 TAXONOMIC ORDER
    category,             -- 04 CATEGORY
    @skip,                -- 05 TAXON CONCEPT ID
    common_name,          -- 06 COMMON NAME
    @skip,                -- 07 SCIENTIFIC NAME
    @skip,                -- 08 SUBSPECIES COMMON NAME
    @skip,                -- 09 SUBSPECIES SCIENTIFIC NAME
    @skip,                -- 10 EXOTIC CODE
    @observation_count,   -- 11 OBSERVATION COUNT
    @skip,                -- 12 BREEDING CODE
    @skip,                -- 13 BREEDING CATEGORY
    @skip,                -- 14 BEHAVIOR CODE
    @skip,                -- 15 AGE/SEX
    @skip,                -- 16 COUNTRY
    @skip,                -- 17 COUNTRY CODE
    @skip,                -- 18 STATE
    @skip,                -- 19 STATE CODE
    @skip,                -- 20 COUNTY
    @skip,                -- 21 COUNTY CODE
    @skip,                -- 22 IBA CODE
    @skip,                -- 23 BCR CODE
    @skip,                -- 24 USFWS CODE
    @skip,                -- 25 ATLAS BLOCK
    @skip,                -- 26 LOCALITY
    @skip,                -- 27 LOCALITY ID
    @skip,                -- 28 LOCALITY TYPE
    @skip,                -- 29 LATITUDE
    @skip,                -- 30 LONGITUDE
    @skip,                -- 31 OBSERVATION DATE
    @skip,                -- 32 TIME OBSERVATIONS STARTED
    @skip,                -- 33 OBSERVER ID
    @skip,                -- 34 OBSERVER ORCID ID
    checklist_id,         -- 35 SAMPLING EVENT IDENTIFIER
    @skip,                -- 36 OBSERVATION TYPE
    @skip,                -- 37 PROTOCOL NAME
    @skip,                -- 38 PROTOCOL CODE
    @skip,                -- 39 PROJECT NAMES
    @skip,                -- 40 PROJECT IDENTIFIERS
    @skip,                -- 41 DURATION MINUTES
    @skip,                -- 42 EFFORT DISTANCE KM
    @skip,                -- 43 EFFORT AREA HA
    @skip,                -- 44 NUMBER OBSERVERS
    @skip,                -- 45 ALL SPECIES REPORTED
    @skip,                -- 46 GROUP IDENTIFIER
    @skip,                -- 47 HAS MEDIA
    @approved,            -- 48 APPROVED
    @skip,                -- 49 REVIEWED
    @skip,                -- 50 REASON
    @skip,                -- 51 CHECKLIST COMMENTS
    @skip,                -- 52 SPECIES COMMENTS
    @skip                 -- 53 Empty field from trailing tab
)
SET
    observation_count = NULLIF(@observation_count, ''),
    approved          = NULLIF(@approved, '');

SHOW WARNINGS LIMIT 20;

SELECT COUNT(*) AS total_rows
FROM checklist_species;