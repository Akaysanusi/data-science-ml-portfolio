-- Table definition
CREATE TABLE family_members (
    id              SERIAL PRIMARY KEY,
    full_name       VARCHAR(150) NOT NULL,
    relationship    VARCHAR(20)  NOT NULL
        CHECK (relationship IN ('Father','Mother','Brother','Sister','Niece','Nephew','Me')),
    gender          VARCHAR(6)   NOT NULL CHECK (gender IN ('Male','Female')),
    date_of_birth   DATE NOT NULL,
    time_of_birth   TIME NOT NULL DEFAULT '00:00',  -- 24-hour; 00:00 if unknown
    date_of_death   DATE CHECK (date_of_death >= date_of_birth),  -- NULL = alive

    -- Parent links: the id of the parent in this same table (NULL if not listed)
    father_id       INT REFERENCES family_members(id),
    mother_id       INT REFERENCES family_members(id),

    marital_status  VARCHAR(10)
        CHECK (marital_status IN ('Single','Married','Divorced','Widowed')),
    spouse_name     VARCHAR(150),

    -- Home
    state_of_origin VARCHAR(50),
    current_city    VARCHAR(80),
    home_address    TEXT,

    -- Contact (can be NULL, e.g. for kids)
    phone_number    VARCHAR(20),
    email           VARCHAR(150),

    photo_path      TEXT  -- file path or web link to the picture
);
