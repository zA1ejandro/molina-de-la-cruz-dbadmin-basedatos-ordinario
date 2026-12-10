USE rutamaya_db;

DELIMITER $$

CREATE PROCEDURE sp_validar_asiento(
    IN p_id_boleto INT, IN p_id_corrida INT, IN p_asiento INT,
    IN p_origen INT, IN p_destino INT, IN p_estado VARCHAR(20))
BEGIN
    DECLARE v_conflicto INT;

    IF p_estado = 'Emitido' THEN
        SELECT COUNT(*) INTO v_conflicto
        FROM Boleto b
        WHERE b.id_corrida = p_id_corrida
          AND b.asiento = p_asiento
          AND b.estado = 'Emitido'
          AND b.id_boleto <> COALESCE(p_id_boleto, 0)
          AND p_origen < b.orden_destino
          AND p_destino > b.orden_origen;

        IF v_conflicto > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El asiento ya esta ocupado en uno o mas tramos solicitados de esta corrida.';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_before_boleto_traslape_insert
BEFORE INSERT ON Boleto
FOR EACH ROW
BEGIN
    CALL sp_validar_asiento(NEW.id_boleto, NEW.id_corrida, NEW.asiento,
                            NEW.orden_origen, NEW.orden_destino, NEW.estado);
END$$

CREATE TRIGGER trg_before_boleto_traslape_update
BEFORE UPDATE ON Boleto
FOR EACH ROW
BEGIN
    CALL sp_validar_asiento(NEW.id_boleto, NEW.id_corrida, NEW.asiento,
                            NEW.orden_origen, NEW.orden_destino, NEW.estado);
END$$

DELIMITER ;