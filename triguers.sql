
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