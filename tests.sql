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
