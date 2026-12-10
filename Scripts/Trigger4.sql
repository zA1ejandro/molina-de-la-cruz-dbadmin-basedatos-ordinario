USE rutamaya_db;

DELIMITER $$

CREATE PROCEDURE sp_validar_cupo_anden(
    IN p_id_asignacion INT, IN p_id_anden INT,
    IN p_inicio DATETIME, IN p_fin DATETIME, IN p_estado VARCHAR(20))
BEGIN
    DECLARE v_cupo INT;
    DECLARE v_ocupados INT;

    IF p_estado IN ('Programada', 'Ocupada') THEN
        SELECT cupo INTO v_cupo FROM Anden WHERE id_anden = p_id_anden;

        SELECT COUNT(*) INTO v_ocupados
        FROM AsignacionAnden aa
        WHERE aa.id_anden = p_id_anden
          AND aa.estado_ocupacion IN ('Programada', 'Ocupada')
          AND aa.id_asignacionAnden <> COALESCE(p_id_asignacion, 0)
          AND p_inicio < aa.hora_fin_programada
          AND p_fin > aa.hora_inicio_programada;

        IF v_ocupados >= v_cupo THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cupo maximo del anden alcanzado en el horario solicitado.';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_before_asignar_anden_insert
BEFORE INSERT ON AsignacionAnden
FOR EACH ROW
BEGIN
    CALL sp_validar_cupo_anden(NEW.id_asignacionAnden, NEW.id_anden,
                               NEW.hora_inicio_programada, NEW.hora_fin_programada, NEW.estado_ocupacion);
END$$

CREATE TRIGGER trg_before_asignar_anden_update
BEFORE UPDATE ON AsignacionAnden
FOR EACH ROW
BEGIN
    CALL sp_validar_cupo_anden(NEW.id_asignacionAnden, NEW.id_anden,
                               NEW.hora_inicio_programada, NEW.hora_fin_programada, NEW.estado_ocupacion);
END$$

DELIMITER ;