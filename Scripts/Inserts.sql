USE rutamaya_db;

INSERT INTO Terminal (id_terminal, nombre_terminal, ubicacion_terminal) VALUES
(1, 'Busta Shinjuku',            'Shinjuku, Tokio'),
(2, 'Terminal Yokohama YCAT',    'Yokohama, Kanagawa'),
(3, 'Terminal Meitetsu Nagoya',  'Nagoya, Aichi'),
(4, 'Terminal Kioto Hachijoguchi','Kioto, Kioto'),
(5, 'Terminal Osaka Umeda',      'Osaka, Osaka'),
(6, 'Terminal Hiroshima',        'Hiroshima, Hiroshima'),
(7, 'Terminal Hakata',           'Fukuoka, Fukuoka'),
(8, 'Terminal Utsunomiya',       'Utsunomiya, Tochigi'),
(9, 'Terminal Nikko',            'Nikko, Tochigi');

INSERT INTO Ruta (id_ruta, nombre_ruta) VALUES
(1, 'Tokaido: Tokio - Osaka'),
(2, 'Sanyo: Osaka - Fukuoka'),
(3, 'Nikko: Tokio - Nikko');

INSERT INTO ParadaIntermedia (id_paradaIntermedia, orden_ruta, distancia, duracion, id_terminal, id_ruta) VALUES
(1,  1,   0,   0, 1, 1),
(2,  2,  30,  45, 2, 1),
(3,  3, 300, 270, 3, 1),
(4,  4, 135, 120, 4, 1),
(5,  5,  55,  60, 5, 1),
(6,  1,   0,   0, 5, 2),
(7,  2, 340, 330, 6, 2),
(8,  3, 280, 270, 7, 2),
(9,  1,   0,   0, 1, 3),
(10, 2, 110, 120, 8, 3),
(11, 3,  40,  50, 9, 3);

INSERT INTO Autobus (id_autobus, numero_asientos, licencia_requerida, estado_autobus) VALUES
(1, 40, 'Grande II',  'Funcional'),
(2, 36, 'Grande II',  'Funcional'),
(3, 28, 'Mediano II', 'Funcional'),
(4, 44, 'Grande II',  'Funcional'),
(5, 40, 'Grande II',  'En mantenimiento'),
(6, 32, 'Mediano II', 'Funcional');

INSERT INTO Conductor (id_conductor, nombre, licencia, caducidad_licencia) VALUES
(1, 'Kenji Tanaka',       'Grande II',  '2028-06-30 23:59:59'),
(2, 'Hiroshi Yamamoto',   'Grande II',  '2028-03-15 23:59:59'),
(3, 'Yuki Sato',          'Grande II',  '2027-12-31 23:59:59'),
(4, 'Takeshi Watanabe',   'Grande II',  '2026-10-01 23:59:59'),
(5, 'Akira Nakamura',     'Grande II',  '2029-01-20 23:59:59'),
(6, 'Sakura Ito',         'Mediano II', '2027-01-05 23:59:59'),
(7, 'Haruto Kobayashi',   'Grande II',  '2028-09-09 23:59:59');

INSERT INTO Anden (id_anden, numero_anden, tipo_operacion, cupo, id_terminal) VALUES
(1,  1, 'Abordaje', 1, 1),  
(2,  2, 'Abordaje', 1, 1),  
(3,  3, 'Descenso', 1, 1),  
(4,  1, 'Paso',     2, 2),  
(5,  1, 'Paso',     2, 3),  
(6,  1, 'Paso',     2, 4),  
(7,  1, 'Abordaje', 1, 5),  
(8,  2, 'Descenso', 1, 5),  
(9,  1, 'Paso',     2, 6),  
(10, 1, 'Descenso', 1, 7),  
(11, 1, 'Paso',     1, 8),  
(12, 1, 'Descenso', 1, 9);  

INSERT INTO Corrida (id_corrida, nombre_corrida, fecha_salida, fecha_llegada, tipoServicio, estado_corrida, id_ruta) VALUES
(1, 'Tokaido Express Matutino',    '2027-01-15 08:00:00', '2027-01-15 16:15:00', 'Ejecutivo',     'Programada', 1),
(2, 'Tokaido Nocturno',            '2027-01-15 22:00:00', '2027-01-16 06:15:00', 'Economico',     'Programada', 1),
(3, 'Sanyo Kyushu Primera',        '2027-01-16 09:00:00', '2027-01-16 19:00:00', 'Primera Clase', 'Programada', 2),
(4, 'Nikko Escapada de Montana',   '2027-01-15 10:00:00', '2027-01-15 12:50:00', 'Economico',     'Programada', 3),
(5, 'Tokaido Primera Clase',       '2027-01-20 09:00:00', '2027-01-20 17:15:00', 'Primera Clase', 'Programada', 1),
(6, 'Tokaido Economico Matutino',  '2027-01-15 08:10:00', '2027-01-15 16:25:00', 'Economico',     'Programada', 1);

INSERT INTO AsignacionAutobus (id_asignacionAutobus, id_corrida, id_autobus, estado_asignacion) VALUES
(1, 1, 5, 'Liberada'),
(2, 1, 1, 'Asignada'),
(3, 3, 2, 'Asignada'),
(4, 5, 4, 'Asignada'),
(5, 6, 6, 'Asignada');

INSERT INTO AsignacionConductor (id_asignacionConductor, id_corrida, id_conductor, rol, estado_asignacion, fecha_liberacion) VALUES
(1, 1, 3, 'Titular', 'Liberada', '2026-12-05 09:00:00'),
(2, 1, 1, 'Titular', 'Asignada', NULL),
(3, 1, 2, 'Relevo',  'Asignada', NULL),
(4, 3, 5, 'Titular', 'Asignada', NULL),
(5, 5, 7, 'Titular', 'Asignada', NULL),
(6, 5, 2, 'Relevo',  'Asignada', NULL),
(7, 6, 7, 'Titular', 'Asignada', NULL);

INSERT INTO AsignacionAnden (id_asignacionAnden, id_corrida, id_anden, hora_inicio_programada, hora_fin_programada, hora_inicio_real, hora_fin_real, estado_ocupacion) VALUES
(1,  1, 1,  '2027-01-15 07:30:00', '2027-01-15 08:00:00', NULL, NULL, 'Programada'),
(2,  1, 4,  '2027-01-15 08:40:00', '2027-01-15 09:00:00', NULL, NULL, 'Programada'),
(3,  1, 8,  '2027-01-15 16:15:00', '2027-01-15 16:45:00', NULL, NULL, 'Programada'),
(4,  6, 2,  '2027-01-15 07:40:00', '2027-01-15 08:10:00', NULL, NULL, 'Programada'),
(5,  6, 4,  '2027-01-15 08:50:00', '2027-01-15 09:10:00', NULL, NULL, 'Programada'),
(6,  3, 7,  '2027-01-16 08:30:00', '2027-01-16 09:00:00', NULL, NULL, 'Programada'),
(7,  3, 10, '2027-01-16 19:00:00', '2027-01-16 19:30:00', NULL, NULL, 'Programada'),
(8,  5, 1,  '2027-01-20 08:30:00', '2027-01-20 09:00:00', NULL, NULL, 'Programada'),
(9,  5, 8,  '2027-01-20 17:15:00', '2027-01-20 17:45:00', NULL, NULL, 'Programada');

INSERT INTO Boleto (id_boleto, nombre_pasajero, asiento, orden_origen, orden_destino, descuento, costo_boleto, estado, fecha_cancelacion, id_corrida) VALUES
(1,  'Aiko Suzuki',      12, 1, 2, 'Ninguno',       1800.00,  'Emitido',   NULL, 1),
(2,  'Ren Takahashi',    12, 2, 4, 'Estudiante',    6800.00,  'Emitido',   NULL, 1),
(3,  'Mei Hayashi',       5, 1, 5, 'Ninguno',      12000.00,  'Emitido',   NULL, 1),
(4,  'Daiki Matsumoto',   6, 1, 5, 'INAPAM',        6000.00,  'Emitido',   NULL, 1),
(5,  'Yui Inoue',        20, 3, 5, 'Menor',         2000.00,  'Emitido',   NULL, 1),
(6,  'Sota Kimura',      21, 1, 3, 'Viaje Redondo', 7200.00,  'Emitido',   NULL, 1),
(7,  'Hana Shimizu',     12, 1, 5, 'Ninguno',      12000.00,  'Cancelado', '2026-12-08 10:00:00', 1),
(8,  'Riku Yamaguchi',    3, 1, 3, 'Ninguno',       9000.00,  'Emitido',   NULL, 3),
(9,  'Nanami Mori',       4, 1, 2, 'Estudiante',    4160.00,  'Emitido',   NULL, 3),
(10, 'Itsuki Abe',        4, 2, 3, 'Ninguno',       4400.00,  'Emitido',   NULL, 3),
(11, 'Haruka Ogawa',      1, 1, 5, 'Ninguno',       9500.00,  'Emitido',   NULL, 5),
(12, 'Kaito Fujita',      2, 1, 3, 'Ninguno',       6500.00,  'Emitido',   NULL, 5),
(13, 'Misaki Okada',      7, 2, 5, 'Estudiante',    6400.00,  'Emitido',   NULL, 5),
(14, 'Yuto Nishimura',    8, 1, 5, 'Ninguno',       9500.00,  'Emitido',   NULL, 5);

INSERT INTO Equipaje (id_equipaje, codigo_talon, peso, descripcion, estado, fecha, validado_por_talon, fecha_entrega, id_boleto, id_corrida) VALUES
(1, 'JP-TKO-0001', 18.50, 'Maleta grande azul',        'Documentado', '2027-01-15 07:35:00', FALSE, NULL, 3,  1),
(2, 'JP-TKO-0002',  6.00, 'Caja de omiyage',           'Documentado', '2027-01-15 07:36:00', FALSE, NULL, 3,  1),
(3, 'JP-TKO-0003',  9.20, 'Mochila de senderismo',     'Documentado', '2027-01-15 07:40:00', FALSE, NULL, 4,  1),
(4, 'JP-OSA-0004',  8.40, 'Maleta de mano',            'Documentado', '2027-01-16 08:35:00', FALSE, NULL, 8,  3),
(5, 'JP-TKO-0005', 12.30, 'Maleta con kimono',         'Documentado', '2027-01-20 08:35:00', FALSE, NULL, 11, 5),
(6, 'JP-TKO-0006', 14.00, 'Bolsa de golf',             'Documentado', '2027-01-20 08:37:00', FALSE, NULL, 11, 5),
(7, 'JP-YOK-0007',  7.50, 'Mochila escolar',           'Documentado', '2027-01-20 09:50:00', FALSE, NULL, 13, 5);