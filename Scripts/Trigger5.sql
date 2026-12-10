USE rutamaya_db;

DELIMITER $$

CREATE TRIGGER trg_after_update_equipaje
AFTER UPDATE ON Equipaje
FOR EACH ROW
BEGIN
    IF NEW.estado = 'Entregado' AND (NEW.validado_por_talon = FALSE OR NEW.fecha_entrega IS NULL) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Para marcar el equipaje como Entregado debe validarse el talon y registrar fecha_entrega.';
    END IF;

    IF NEW.estado <> OLD.estado THEN
        INSERT INTO HistorialEquipaje (id_equipaje, estado_anterior, estado_nuevo, fecha_cambio, observacion)
        VALUES (NEW.id_equipaje, OLD.estado, NEW.estado, NOW(), 'Cambio de estado automatico por trigger');
    END IF;
END$$

DELIMITER ;