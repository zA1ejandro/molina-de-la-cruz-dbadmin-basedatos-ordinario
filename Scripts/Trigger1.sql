USE rutamaya_db;

DELIMITER $$

CREATE TRIGGER trg_after_cancelar_corrida
AFTER UPDATE ON Corrida
FOR EACH ROW
BEGIN
    IF NEW.estado_corrida = 'Cancelada' AND OLD.estado_corrida <> 'Cancelada' THEN

        UPDATE Boleto
        SET estado = 'Cancelado', fecha_cancelacion = NOW()
        WHERE id_corrida = NEW.id_corrida AND estado = 'Emitido';

        UPDATE AsignacionConductor
        SET estado_asignacion = 'Liberada', fecha_liberacion = NOW()
        WHERE id_corrida = NEW.id_corrida AND estado_asignacion = 'Asignada';

        UPDATE AsignacionAutobus
        SET estado_asignacion = 'Liberada'
        WHERE id_corrida = NEW.id_corrida AND estado_asignacion = 'Asignada';

        UPDATE AsignacionAnden
        SET estado_ocupacion = 'Cancelada'
        WHERE id_corrida = NEW.id_corrida AND estado_ocupacion IN ('Programada', 'Ocupada');

        UPDATE Equipaje
        SET estado = 'Devolucion pendiente'
        WHERE id_corrida = NEW.id_corrida AND estado = 'Documentado';

    END IF;
END$$

DELIMITER ;