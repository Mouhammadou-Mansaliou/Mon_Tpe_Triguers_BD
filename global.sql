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

-- =========================
-- INDEX 
-- =========================
CREATE INDEX idx_nom_region ON region(nom_region);

-- =========================
-- TABLE AUDIT
-- =========================
CREATE TABLE IF NOT EXISTS Audit_region (
    id_audit INT PRIMARY KEY AUTO_INCREMENT,
    id_region INT,
    nom_region VARCHAR(50) NOT NULL,
    population INT,
    action VARCHAR(10),
    date_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- TRIGGERS
-- =========================

-- INSERT
DROP TRIGGER IF EXISTS trigger_insert_region;
DELIMITER //
CREATE TRIGGER trigger_insert_region
BEFORE INSERT ON region
FOR EACH ROW
BEGIN
    SET NEW.nom_region = UPPER(NEW.nom_region);
END//
DELIMITER ;

-- UPDATE
DROP TRIGGER IF EXISTS trigger_update_region;
DELIMITER //
CREATE TRIGGER trigger_update_region
AFTER UPDATE ON region
FOR EACH ROW
BEGIN
    INSERT INTO Audit_region (id_region, nom_region, population, action)
    VALUES (NEW.id_region, NEW.nom_region, NEW.population, 'UPDATE');
END//
DELIMITER ;

-- DELETE
DROP TRIGGER IF EXISTS trigger_delete_region;
DELIMITER //
CREATE TRIGGER trigger_delete_region
BEFORE DELETE ON region
FOR EACH ROW
BEGIN
    INSERT INTO Audit_region (id_region, nom_region, population, action)
    VALUES (OLD.id_region, OLD.nom_region, OLD.population, 'DELETE');
END//
DELIMITER ;

-

- =========================
-- DONNÉES DE TEST
-- =========================

-- INSERT REGION
INSERT INTO region (nom_region, population)
VALUES 
('adamaoua', 1200000),
('centre', 3000000);

-- Vérification (MAJUSCULES)
SELECT * FROM region;

-- INSERT LEGUME
INSERT INTO Legume (nom_legume, couleur)
VALUES 
('Carotte', 'Orange'),
('Tomate', 'Rouge');

-- Vérification
SELECT * FROM Legume;

-- INSERT CULTIVER
INSERT INTO Cultiver (id_legume, id_region)
VALUES 
(1, 1),
(2, 2);

-- Vérification
SELECT * FROM Cultiver;

-- =========================
-- TEST UPDATE
-- =========================
UPDATE region
SET population = 1500000
WHERE id_region = 1;

SELECT * FROM Audit_region;

-- =========================
-- TEST DELETE
-- =========================
DELETE FROM region
WHERE id_region = 2;

SELECT * FROM Audit_region;

-- =========================
-- TEST CONTRAINTE FK
-- =========================
-- Doit échouer si region 2 supprimée
INSERT INTO Cultiver (id_legume, id_region)
VALUES (1, 2);

-- =========================
-- TEST JOIN
-- =========================
SELECT 
    l.nom_legume,
    l.couleur,
    r.nom_region
FROM Cultiver c
JOIN Legume l ON c.id_legume = l.id_legume
JOIN region r ON c.id_region = r.id_region;
