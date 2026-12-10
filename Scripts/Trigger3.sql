USE rutamaya_db;

DELIMITER $$

CREATE PROCEDURE sp_validar_conductor(IN p_id_asignacion INT, IN p_id_corrida INT, IN p_id_conductor INT)
BEGIN
    DECLARE v_salida DATETIME;
    DECLARE v_llegada DATETIME;
    DECLARE v_caducidad DATETIME;
    DECLARE v_traslape INT;
    DECLARE v_descanso INT;

    SELECT fecha_salida, fecha_llegada INTO v_salida, v_llegada
    FROM Corrida WHERE id_corrida = p_id_corrida;

    SELECT caducidad_licencia INTO v_caducidad
    FROM Conductor WHERE id_conductor = p_id_conductor;

    IF v_caducidad IS NULL OR DATE(v_caducidad) < DATE(v_llegada) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El conductor no cuenta con licencia vigente para la fecha de la corrida.';
    END IF;

    SELECT COUNT(*) INTO v_traslape
    FROM AsignacionConductor ac
    JOIN Corrida c ON c.id_corrida = ac.id_corrida
    WHERE ac.id_conductor = p_id_conductor
      AND ac.estado_asignacion = 'Asignada'
      AND ac.id_asignacionConductor <> COALESCE(p_id_asignacion, 0)
      AND c.estado_corrida <> 'Cancelada'
      AND c.id_corrida <> p_id_corrida
      AND v_salida < c.fecha_llegada
      AND v_llegada > c.fecha_salida;

    IF v_traslape > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El conductor ya tiene una corrida asignada en horario traslapado.';
    END IF;

    SELECT COUNT(*) INTO v_descanso
    FROM AsignacionConductor ac
    JOIN Corrida c ON c.id_corrida = ac.id_corrida
    WHERE ac.id_conductor = p_id_conductor
      AND ac.estado_asignacion = 'Asignada'
      AND ac.id_asignacionConductor <> COALESCE(p_id_asignacion, 0)
      AND c.estado_corrida <> 'Cancelada'
      AND c.id_corrida <> p_id_corrida
      AND v_salida < DATE_ADD(c.fecha_llegada, INTERVAL 8 HOUR)
      AND v_llegada > DATE_SUB(c.fecha_salida, INTERVAL 8 HOUR);

    IF v_descanso > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El conductor no cumple el minimo de 8 horas de descanso entre corridas.';
    END IF;
END$$

CREATE TRIGGER trg_before_asignar_conductor_insert
BEFORE INSERT ON AsignacionConductor
FOR EACH ROW
BEGIN
    IF NEW.estado_asignacion = 'Asignada' THEN
        CALL sp_validar_conductor(NEW.id_asignacionConductor, NEW.id_corrida, NEW.id_conductor);
    END IF;
END$$

CREATE TRIGGER trg_before_asignar_conductor_update
BEFORE UPDATE ON AsignacionConductor
FOR EACH ROW
BEGIN
    IF NEW.estado_asignacion = 'Asignada' THEN
        CALL sp_validar_conductor(NEW.id_asignacionConductor, NEW.id_corrida, NEW.id_conductor);
    END IF;
END$$

DELIMITER ;