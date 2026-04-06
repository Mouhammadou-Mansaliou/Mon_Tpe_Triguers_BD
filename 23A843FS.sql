USE `23A843FS`;

-- =========================
-- TABLE REGION
-- =========================
CREATE TABLE IF NOT EXISTS region (
    id_region INT PRIMARY KEY AUTO_INCREMENT,
    nom_region VARCHAR(50) NOT NULL UNIQUE,
    population INT
);

-- =========================
-- TABLE LEGUME
-- =========================
CREATE TABLE IF NOT EXISTS Legume (
    id_legume INT PRIMARY KEY AUTO_INCREMENT,
    nom_legume VARCHAR(50) NOT NULL UNIQUE,
    couleur VARCHAR(20) NOT NULL
);

-- =========================
-- TABLE CULTIVER
-- =========================
CREATE TABLE IF NOT EXISTS Cultiver (
    id_legume INT,
    id_region INT,
    PRIMARY KEY (id_legume, id_region),
    FOREIGN KEY (id_legume) REFERENCES Legume(id_legume) ON DELETE CASCADE,
    FOREIGN KEY (id_region) REFERENCES region(id_region) ON DELETE CASCADE
);