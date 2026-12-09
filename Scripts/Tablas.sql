CREATE DATABASE IF NOT EXISTS rutamaya_db;
USE rutamaya_db;

CREATE TABLE IF NOT EXISTS Terminal(
    id_terminal INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre_terminal VARCHAR(100) NOT NULL,
    ubicacion_terminal VARCHAR(150) NOT NULL
);

CREATE TABLE IF NOT EXISTS Ruta(
    id_ruta INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre_ruta VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS ParadaIntermedia(
    id_paradaIntermedia INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    orden_ruta INT NOT NULL,
    distancia INT NOT NULL,
    duracion INT NOT NULL,
    id_terminal INT NOT NULL,
    id_ruta INT NOT NULL,
    CONSTRAINT check_parada_orden_ruta CHECK (orden_ruta > 0),
    CONSTRAINT check_parada_distancia CHECK (distancia >= 0),
    CONSTRAINT check_parada_duracion CHECK (duracion >= 0),
    CONSTRAINT fk_parada_terminal FOREIGN KEY (id_terminal) REFERENCES Terminal(id_terminal),
    CONSTRAINT fk_parada_ruta FOREIGN KEY (id_ruta) REFERENCES Ruta(id_ruta)
);

CREATE TABLE IF NOT EXISTS Corrida(
    id_corrida INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre_corrida VARCHAR(100) NOT NULL,
    fecha_salida DATETIME NOT NULL,
    fecha_llegada DATETIME NOT NULL,
    tipoServicio VARCHAR(30) NOT NULL,
    estado_corrida VARCHAR(20) NOT NULL,
    id_ruta INT NOT NULL,
    CONSTRAINT check_corrida_fechas CHECK (fecha_llegada > fecha_salida),
    CONSTRAINT check_corrida_tipo_servicio CHECK (tipoServicio IN ('Economico','Primera Clase','Ejecutivo')),
    CONSTRAINT check_corrida_estado CHECK (estado_corrida IN ('Programada','Cancelada')),
    CONSTRAINT fk_corrida_ruta FOREIGN KEY (id_ruta) REFERENCES Ruta(id_ruta)
);

CREATE TABLE IF NOT EXISTS Autobus(
    id_autobus INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    numero_asientos INT NOT NULL,
    licencia_requerida VARCHAR(20) NOT NULL,
    estado_autobus VARCHAR(30) NOT NULL,
    CONSTRAINT check_autobus_asientos CHECK (numero_asientos > 0),
    CONSTRAINT check_autobus_estado CHECK (estado_autobus IN ('En mantenimiento','Funcional'))
);

CREATE TABLE IF NOT EXISTS Conductor(
    id_conductor INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    licencia VARCHAR(20) NOT NULL,
    caducidad_licencia DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS Anden(
    id_anden INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    numero_anden INT NOT NULL,
    tipo_operacion VARCHAR(20) NOT NULL,
    cupo INT NOT NULL,
    id_terminal INT NOT NULL,
    CONSTRAINT check_anden_numero CHECK (numero_anden > 0),
    CONSTRAINT check_anden_tipo_operacion CHECK (tipo_operacion IN ('Abordaje','Descenso','Paso')),
    CONSTRAINT check_anden_cupo CHECK (cupo > 0),
    CONSTRAINT fk_anden_terminal FOREIGN KEY (id_terminal) REFERENCES Terminal(id_terminal)
);

CREATE TABLE IF NOT EXISTS Boleto(
    id_boleto INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre_pasajero VARCHAR(100) NOT NULL,
    asiento INT NOT NULL,
    orden_origen INT NOT NULL,
    orden_destino INT NOT NULL,
    descuento VARCHAR(20) NOT NULL,
    costo_boleto DECIMAL(10,2) NOT NULL,
    estado VARCHAR(20) NOT NULL,
    fecha_cancelacion DATETIME,
    id_corrida INT NOT NULL,
    CONSTRAINT check_boleto_asiento CHECK (asiento > 0),
    CONSTRAINT check_boleto_orden_origen CHECK (orden_origen > 0),
    CONSTRAINT check_boleto_orden_destino CHECK (orden_destino > orden_origen),
    CONSTRAINT check_boleto_descuento CHECK (descuento IN ('Ninguno','Estudiante','INAPAM','Menor','Viaje Redondo')),
    CONSTRAINT check_boleto_costo CHECK (costo_boleto > 0),
    CONSTRAINT check_boleto_estado CHECK (estado IN ('Emitido','Cancelado')),
    CONSTRAINT fk_boleto_corrida FOREIGN KEY (id_corrida) REFERENCES Corrida(id_corrida)
);

CREATE TABLE IF NOT EXISTS Equipaje(
    id_equipaje INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    codigo_talon VARCHAR(50) UNIQUE NOT NULL,
    peso DECIMAL(6,2) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    estado VARCHAR(30) NOT NULL,
    fecha DATETIME NOT NULL,
    validado_por_talon BOOLEAN DEFAULT FALSE NOT NULL,
    fecha_entrega DATETIME,
    id_boleto INT NOT NULL,
    id_corrida INT NOT NULL,
    CONSTRAINT check_equipaje_peso CHECK (peso > 0),
    CONSTRAINT check_equipaje_estado CHECK (estado IN ('Documentado','En transito','Descargado','Entregado','Devolucion pendiente')),
    CONSTRAINT fk_equipaje_boleto FOREIGN KEY (id_boleto) REFERENCES Boleto(id_boleto),
    CONSTRAINT fk_equipaje_corrida FOREIGN KEY (id_corrida) REFERENCES Corrida(id_corrida)
);

CREATE TABLE IF NOT EXISTS AsignacionAutobus(
    id_asignacionAutobus INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_corrida INT NOT NULL,
    id_autobus INT NOT NULL,
    estado_asignacion VARCHAR(20) NOT NULL,
    CONSTRAINT check_asigautobus_estado CHECK (estado_asignacion IN ('Asignada','Liberada')),
    CONSTRAINT fk_asigautobus_corrida FOREIGN KEY (id_corrida) REFERENCES Corrida(id_corrida),
    CONSTRAINT fk_asigautobus_autobus FOREIGN KEY (id_autobus) REFERENCES Autobus(id_autobus)
);

CREATE TABLE IF NOT EXISTS AsignacionConductor(
    id_asignacionConductor INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_corrida INT NOT NULL,
    id_conductor INT NOT NULL,
    rol VARCHAR(20) NOT NULL,
    estado_asignacion VARCHAR(20) NOT NULL,
    fecha_liberacion DATETIME,
    CONSTRAINT check_asigconductor_rol CHECK (rol IN ('Titular','Relevo')),
    CONSTRAINT check_asigconductor_estado CHECK (estado_asignacion IN ('Asignada','Liberada')),
    CONSTRAINT fk_asigconductor_corrida FOREIGN KEY (id_corrida) REFERENCES Corrida(id_corrida),
    CONSTRAINT fk_asigconductor_conductor FOREIGN KEY (id_conductor) REFERENCES Conductor(id_conductor)
);

CREATE TABLE IF NOT EXISTS AsignacionAnden(
    id_asignacionAnden INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_corrida INT NOT NULL,
    id_anden INT NOT NULL,
    hora_inicio_programada DATETIME NOT NULL,
    hora_fin_programada DATETIME NOT NULL,
    hora_inicio_real DATETIME,
    hora_fin_real DATETIME,
    estado_ocupacion VARCHAR(20) NOT NULL,
    CONSTRAINT check_asiganden_estado CHECK (estado_ocupacion IN ('Programada','Ocupada','Cancelada')),
    CONSTRAINT fk_asiganden_corrida FOREIGN KEY (id_corrida) REFERENCES Corrida(id_corrida),
    CONSTRAINT fk_asiganden_anden FOREIGN KEY (id_anden) REFERENCES Anden(id_anden)
);

CREATE TABLE IF NOT EXISTS HistorialEquipaje(
    id_historialEquipaje INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    id_equipaje INT NOT NULL,
    estado_anterior VARCHAR(30) NOT NULL,
    estado_nuevo VARCHAR(30) NOT NULL,
    fecha_cambio DATETIME NOT NULL,
    observacion VARCHAR(255),
    CONSTRAINT fk_histequipaje_equipaje FOREIGN KEY (id_equipaje) REFERENCES Equipaje(id_equipaje)
);