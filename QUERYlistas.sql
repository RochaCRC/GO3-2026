-- Crear base de datos
DROP DATABASE IF EXISTS asistencia_qr;
CREATE DATABASE asistencia_qr CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE asistencia_qr;

-- Crear tabla de ubicaciones con ID escaneable
CREATE TABLE ubicaciones (
    id VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- Tabla de estudiantes
CREATE TABLE estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    seccion VARCHAR(20) NOT NULL,
    identificacion VARCHAR(20),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    tipo_programa ENUM('Taller A', 'Taller B', 'Especialidad') DEFAULT NULL,
    especialidad VARCHAR(100), -- solo se usa si el tipo_programa = 'Especialidad'
    salida_autorizada BOOLEAN DEFAULT FALSE
);

-- Tabla de usuarios (profesores y otros)
CREATE TABLE usuarios (
    id INT PRIMARY KEY,                    -- ID personal, escaneable
    nombre VARCHAR(100) NOT NULL,
    rol VARCHAR(20) NOT NULL,
    materia VARCHAR(100),
    ubicacion_id VARCHAR(20),             -- CAMBIO: antes era INT
    FOREIGN KEY (ubicacion_id) REFERENCES ubicaciones(id)
);


-- Tabla de asistencias
CREATE TABLE asistencia (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    estudiante_id INT NOT NULL,
    ubicacion_id VARCHAR(20) NOT NULL,
    tipo ENUM('entrada', 'salida') NOT NULL DEFAULT 'entrada', -- switch para vigilante
    fecha DATE NOT NULL DEFAULT CURRENT_DATE,
    hora TIME NOT NULL DEFAULT CURRENT_TIME,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
    FOREIGN KEY (ubicacion_id) REFERENCES ubicaciones(id)
);

-- ✅ Crear nueva tabla robusta para control total
CREATE TABLE tickets_comedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    estudiante_id INT NOT NULL,
    fecha DATE NOT NULL,
    emitido_por INT, -- usuario_id del comedor
    usado BOOLEAN DEFAULT FALSE,
    revocado BOOLEAN DEFAULT FALSE,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
    FOREIGN KEY (emitido_por) REFERENCES usuarios(id),
    UNIQUE(estudiante_id, fecha) -- impide duplicar para el mismo día
);

-- Tabla para formulario de autorización de salidas
CREATE TABLE salidas_autorizadas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    autoriza_id INT NOT NULL,
    tipo ENUM('individual', 'grupo', 'especialidad') NOT NULL,
    estudiante_id INT,         -- solo se usa si tipo = 'individual'
    seccion VARCHAR(10),       -- solo se usa si tipo = 'grupo'
    especialidad VARCHAR(100), -- solo se usa si tipo = 'especialidad'
    fecha DATE NOT NULL DEFAULT CURRENT_DATE,
    hora TIME NOT NULL DEFAULT CURRENT_TIME,
    comentario TEXT,
    FOREIGN KEY (autoriza_id) REFERENCES usuarios(id),
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id)
);


-- INSERTS ===================================================




-- Sección 7-1 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('AGUILAR CHAVES MAIKEL', '7-1', 'Taller A', 'activo'),
('BARQUERO ALTAMIRANO BRANDONY', '7-1', 'Taller A', 'activo'),
('BRENES SEGURA AMBAR', '7-1', 'Taller A', 'activo'),
('CAMPOS LOAIZA WALTER', '7-1', 'Taller A', 'activo'),
('CASTILLO HENRY SHEILYN', '7-1', 'Taller A', 'activo'),
('CENTENO ARIAS ISAAC DANIEL', '7-1', 'Taller A', 'activo'),
('GONZALEZ GUTIÉRREZ MARÍA MILAGRO', '7-1', 'Taller A', 'activo'),
('LÓPEZ JIMÉNEZ DANIEL', '7-1', 'Taller A', 'activo'),
('MONTOYA CALDERÓN JAFET', '7-1', 'Taller A', 'activo'),
('OTAROLA VARGAS SAMANTA', '7-1', 'Taller A', 'activo'),
('ROJAS CAMPOS JEICOB', '7-1', 'Taller A', 'activo'),
('SALAZAR MOLINA SEBASTIÁN', '7-1', 'Taller A', 'activo'),
('SÁNCHEZ FONSECA ANGELO', '7-1', 'Taller A', 'activo'),
('ULLOA SANDÍ RACHEL', '7-1', 'Taller A', 'activo'),
('UMAÑA MONTERO SANTIAGO', '7-1', 'Taller A', 'activo'),
('TORRES UMAÑA EVANY', '7-1', 'Taller A', 'activo');

-- Sección 7-1 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ARAYA QUESADA KIARA CAMILA', '7-1', 'Taller B', 'activo'),
('BARQUERO MARTÍNEZ KEVIN', '7-1', 'Taller B', 'activo'),
('BENAVIDES SANDOVAL KIARY', '7-1', 'Taller B', 'activo'),
('BRENES FONSECA EMANUEL', '7-1', 'Taller B', 'activo'),
('CAMPOS ARIAS ANGIE', '7-1', 'Taller B', 'activo'),
('CORDERO CEDEÑO ANDREY', '7-1', 'Taller B', 'activo'),
('LEITON LY MATIAS', '7-1', 'Taller B', 'activo'),
('LÓPEZ SERRANO MATIAS', '7-1', 'Taller B', 'activo'),
('ORTEGA QUESADA SHEYLA JIMENA', '7-1', 'Taller B', 'activo'),
('PEREIRA SANDÍ DEMIAN', '7-1', 'Taller B', 'activo'),
('ROJAS QUIRÓS ALLISON', '7-1', 'Taller B', 'activo'),
('SÁNCHEZ CALDERÓN VALENTINA', '7-1', 'Taller B', 'activo'),
('SOLANO CHACÓN CRISTOPHER', '7-1', 'Taller B', 'activo'),
('TORRES RIVERA JAHAZIEL', '7-1', 'Taller B', 'activo'),
('UMAÑA CERDAS GERALD', '7-1', 'Taller B', 'activo');

-- Sección 7-2 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALFARO DUARTE NAIKEL', '7-2', 'Taller A', 'activo'),
('CAMPOS ZUÑIGA AIDELYN', '7-2', 'Taller A', 'activo'),
('CARRION LOAIZA KIARA', '7-2', 'Taller A', 'activo'),
('CHINCHILLA BARQUERO CRISTOPHER', '7-2', 'Taller A', 'activo'),
('HERNÁNDEZ MONTOYA EMMANUEL', '7-2', 'Taller A', 'activo'),
('LEITON ALFARO MATIAS', '7-2', 'Taller A', 'activo'),
('MONTENEGRO CASTELLÓN ISHAVANNY', '7-2', 'Taller A', 'activo'),
('NUÑEZ RODRÍGUEZ SANTIAGO', '7-2', 'Taller A', 'activo'),
('PÉREZ VALVERDE JOSUÉ', '7-2', 'Taller A', 'activo'),
('RAMÍREZ FLORES KRISJANY', '7-2', 'Taller A', 'activo'),
('RAMIREZ ULLOA MARYPAZ', '7-2', 'Taller A', 'activo'),
('SALAZAR MACHADO JOSHUA', '7-2', 'Taller A', 'activo'),
('SERRANO BARQUERO AMANDA', '7-2', 'Taller A', 'activo'),
('SOLANO CHAVARRÍA IKER DANIEL', '7-2', 'Taller A', 'activo'),
('ULLOA NAJERA EMILIO', '7-2', 'Taller A', 'activo');

-- Sección 7-2 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALTAMIRANO AZOFEIFA KRISTEL', '7-2', 'Taller B', 'activo'),
('ALFARO ALVARADO ANDREW', '7-2', 'Taller B', 'activo'),
('CANO ALVARADO ESTEBAN', '7-2', 'Taller B', 'activo'),
('CASCANTE FLORES BRYAN', '7-2', 'Taller B', 'activo'),
('CHAVARRÍA VINDAS SASHA', '7-2', 'Taller B', 'activo'),
('HERNÁNDEZ PÉREZ EVAN', '7-2', 'Taller B', 'activo'),
('MOYA DELGADO MELISA', '7-2', 'Taller B', 'activo'),
('NUÑEZ HURTADO SANTIAGO', '7-2', 'Taller B', 'activo'),
('ORTÍZ OCONITRILLO MATTIAS', '7-2', 'Taller B', 'activo'),
('RAMÍREZ MÉNDEZ IVANNA', '7-2', 'Taller B', 'activo'),
('RETANA CERVANTES ALLISON', '7-2', 'Taller B', 'activo'),
('SALAZAR SÁNCHEZ NAIDELYN', '7-2', 'Taller B', 'activo'),
('SEGURA QUESADA BRANDON', '7-2', 'Taller B', 'activo'),
('SERRANO REDONDO SANTIAGO', '7-2', 'Taller B', 'activo'),
('VILLALTA ROMÁN AARON', '7-2', 'Taller B', 'activo');

-- Sección 7-3 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Aguilar Segura Brittany', '7-3', 'Taller A', 'activo'),
('Alvarado Monge Esteban', '7-3', 'Taller A', 'activo'),
('Arias Martínez Johan', '7-3', 'Taller A', 'activo'),
('Baca Hernández Sofía', '7-3', 'Taller A', 'activo'),
('Céspedes Castillo Isaac', '7-3', 'Taller A', 'activo'),
('Chaves Quirós Santiago', '7-3', 'Taller A', 'activo'),
('Guzman Alvarado Ashley', '7-3', 'Taller A', 'activo'),
('Martínez Masis Isaac', '7-3', 'Taller A', 'activo'),
('Masís Zuñiga Justin', '7-3', 'Taller A', 'activo'),
('Meoño Hernández Aysha', '7-3', 'Taller A', 'activo'),
('Morales Fallas Fabiana', '7-3', 'Taller A', 'activo'),
('Nelson Urbina Karisha', '7-3', 'Taller A', 'activo'),
('Sancho Calvo Guayat', '7-3', 'Taller A', 'activo'),
('Segura Gómez Kevin', '7-3', 'Taller A', 'activo'),
('Solano Hernández Mariangel', '7-3', 'Taller A', 'activo'),
('Vallejo Solano Kilian Aldair', '7-3', 'Taller A', 'activo');

-- Sección 7-3 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Alvarado Alvarado José Fabricio', '7-3', 'Taller B', 'activo'),
('Alvarado Leiva Pablo', '7-3', 'Taller B', 'activo'),
('Brenes Vindas Astrid', '7-3', 'Taller B', 'activo'),
('Castillo Corrales Kaitlyn Naomi', '7-3', 'Taller B', 'activo'),
('Chavarría Gómez Alicia', '7-3', 'Taller B', 'activo'),
('Cordero Loaiza Michael', '7-3', 'Taller B', 'activo'),
('Fonseca Angulo Valentina', '7-3', 'Taller B', 'activo'),
('Mata Brenes Joel Alejandro', '7-3', 'Taller B', 'activo'),
('Mora Duran Kristy', '7-3', 'Taller B', 'activo'),
('Morales Solano Ismael', '7-3', 'Taller B', 'activo'),
('Rojas Dannenberger Kristell', '7-3', 'Taller B', 'activo'),
('Segura Moya Isaac', '7-3', 'Taller B', 'activo'),
('Solano Solano Eidan', '7-3', 'Taller B', 'activo'),
('Tames Mejía Jaden David', '7-3', 'Taller B', 'activo'),
('Umaña Torres Owen', '7-3', 'Taller B', 'activo');


-- Sección 7-4 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO GAMBOA DAVID', '7-4', 'Taller A', 'activo'),
('BURKE GÓMEZ SHARON', '7-4', 'Taller A', 'activo'),
('CALDERÓN HIDALGO EICKEL', '7-4', 'Taller A', 'activo'),
('CHAVES HERNÁNDEZ JEICOB', '7-4', 'Taller A', 'activo'),
('CHINCHILLA VALVERDE MARIPAZ', '7-4', 'Taller A', 'activo'),
('FALLAS BARRIENTOS DILAN', '7-4', 'Taller A', 'activo'),
('LOGO QUESADA EVONY', '7-4', 'Taller A', 'activo'),
('MARTÍNEZ CALDERÓN MEISEL', '7-4', 'Taller A', 'activo'),
('MELÉNDEZ BARQUERO MARIANGEL', '7-4', 'Taller A', 'activo'),
('MENESES MONTERO JOHEL', '7-4', 'Taller A', 'activo'),
('QUIRÓS ALVARADO ELIAS', '7-4', 'Taller A', 'activo'),
('RETANA COTO SIANNY', '7-4', 'Taller A', 'activo'),
('ROJAS ALVARADO JOSÉ ALBERTO', '7-4', 'Taller A', 'activo'),
('ROJAS QUIRÓS EITHAN', '7-4', 'Taller A', 'activo'),
('SEQUEIRA ROMÁN MARIANGEL', '7-4', 'Taller A', 'activo'),
('SOLANO QUESADA KEISHA', '7-4', 'Taller A', 'activo');

-- Sección 7-4 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ARAYA SERRANO JESLYN', '7-4', 'Taller B', 'activo'),
('ARAYA UMAÑA FABRIZIO', '7-4', 'Taller B', 'activo'),
('BRENES COTO ALANIS', '7-4', 'Taller B', 'activo'),
('CASTILLO TAMES ANDREA', '7-4', 'Taller B', 'activo'),
('ELIZONDO ANCHÍA NIKOLAS', '7-4', 'Taller B', 'activo'),
('GUZMÁN FONSECA ELIAN', '7-4', 'Taller B', 'activo'),
('LORÍA HERRERA GREDDY', '7-4', 'Taller B', 'activo'),
('MATA SOLANO DILAN', '7-4', 'Taller B', 'activo'),
('MONESTEL PÉREZ ABIGAIL', '7-4', 'Taller B', 'activo'),
('MORA OROZCO JARED', '7-4', 'Taller B', 'activo'),
('QUIRÓS VALVERDE ELISAMA', '7-4', 'Taller B', 'activo'),
('RETANA CASTILLO LEONARDO', '7-4', 'Taller B', 'activo'),
('RODRÍGUEZ SEQUEIRA JOSÚE DAVID', '7-4', 'Taller B', 'activo'),
('SANABRIA ALVARADO DEREK', '7-4', 'Taller B', 'activo'),
('VÁSQUEZ RAMÍREZ IVAN', '7-4', 'Taller B', 'activo');


-- Sección 8-1 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('BRENES PADILLA MICHELLE GABRIELA', '8-1', 'Taller A', 'activo'),
('CAMPOS QUIROS LUIS DAVID', '8-1', 'Taller A', 'activo'),
('CERDAS UMAÑA MONSERRATH', '8-1', 'Taller A', 'activo'),
('GOMEZ CHAVES MILEY', '8-1', 'Taller A', 'activo'),
('LOAIZA BRICEÑO SAID', '8-1', 'Taller A', 'activo'),
('MARIN BRENES JOSE DAVID', '8-1', 'Taller A', 'activo'),
('MEOÑO CALVO DYLAN', '8-1', 'Taller A', 'activo'),
('PEREZ VEGA DYLAN ANDRES', '8-1', 'Taller A', 'activo'),
('RAMIREZ SOLANO ANGELINE GABRIELA', '8-1', 'Taller A', 'activo'),
('RAMOS CHAVES IAN KALETH', '8-1', 'Taller A', 'activo'),
('SEQUEIRA ARAYA MEGAN FIORELLA', '8-1', 'Taller A', 'activo'),
('SERRANO RAMIREZ MATIAS', '8-1', 'Taller A', 'activo'),
('SOLANO AGUILAR ARIAN JOEL', '8-1', 'Taller A', 'activo'),
('SOLANO DELGADO YEILIN', '8-1', 'Taller A', 'activo'),
('SOLANO MORA SEBASTIAN', '8-1', 'Taller A', 'activo'),
('ULLOA SOLANO JUSTIN MATHIAS', '8-1', 'Taller A', 'activo');

-- Sección 8-1 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ARROYO ZUÑIGA KEYLA JIMENA', '8-1', 'Taller B', 'activo'),
('CARVAJAL CAMACHO SOL EIMY', '8-1', 'Taller B', 'activo'),
('CASTRO SOLANO CRISTOPHER', '8-1', 'Taller B', 'activo'),
('CHANTO ACUÑA ARIANDY NAYELI', '8-1', 'Taller B', 'activo'),
('CORDERO RODRIGUEZ DHANIER ANTONIO', '8-1', 'Taller B', 'activo'),
('HERNANDEZ SOLANO MISAEL SAUL', '8-1', 'Taller B', 'activo'),
('JUAREZ NUÑEZ NATALY FABIOLA', '8-1', 'Taller B', 'activo'),
('LOPEZ SOLANO ALEXA SAMANTHA', '8-1', 'Taller B', 'activo'),
('LORIA LEIVA ARIANA', '8-1', 'Taller B', 'activo'),
('MARIN MADRIZ LUCIANA', '8-1', 'Taller B', 'activo'),
('OROZCO MORA NAIQUEL JESUS', '8-1', 'Taller B', 'activo'),
('QUESADA CERDAS MATTEO', '8-1', 'Taller B', 'activo'),
('QUIROS BRENES VALENTINA ANGELES', '8-1', 'Taller B', 'activo'),
('SANABRIA BARBOZA EIDAN ISAIAS', '8-1', 'Taller B', 'activo'),
('SOLANO QUIROS BRIANA', '8-1', 'Taller B', 'activo'),
('VEGA IROLA DILAN SEBASTIAN', '8-1', 'Taller B', 'activo');


-- Sección 8-2 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ACUÑA PIZARRO VALENTINA', '8-2', 'Taller A', 'activo'),
('CALDERON ARAYA ELIANA PAOLA', '8-2', 'Taller A', 'activo'),
('CALVO PIEDRA DILAN MATIAS', '8-2', 'Taller A', 'activo'),
('CASCANTE CEDEÑO VALERIA', '8-2', 'Taller A', 'activo'),
('CASTILLO GUTIERREZ MELISSA INES', '8-2', 'Taller A', 'activo'),
('CESPEDES DELGADO VALERY SOFIA', '8-2', 'Taller A', 'activo'),
('COREA MEJIA IAN ALEXANDER', '8-2', 'Taller A', 'activo'),
('COTO VARGAS CRISTIAN JULIAN', '8-2', 'Taller A', 'activo'),
('GARITA RIVAS SAID CHANAN', '8-2', 'Taller A', 'activo'),
('GONZALEZ VARGAS EVOLET MONTSERRAT', '8-2', 'Taller A', 'activo'),
('JIMENEZ COTO KENDY TIARA', '8-2', 'Taller A', 'activo'),
('MASIS VARGAS JOHN', '8-2', 'Taller A', 'activo'),
('MENA CALVO NANCY JIMENA', '8-2', 'Taller A', 'activo'),
('TORRES BACA JOEL', '8-2', 'Taller A', 'activo'),
('UGALDE SOLANO EVA VICTORIA', '8-2', 'Taller A', 'activo'),
('SOLANO ABARCA MATHIAS ISAAC', '8-2', 'Taller A', 'activo');

-- Sección 8-2 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO BADILLA BRITANY', '8-2', 'Taller B', 'activo'),
('ARAYA ACUÑA DILANA ANGELES', '8-2', 'Taller B', 'activo'),
('BRENES GRANADOS CRISTOPHER', '8-2', 'Taller B', 'activo'),
('CALDERON SANCHEZ VALERY', '8-2', 'Taller B', 'activo'),
('CASTILLO RAMIREZ DILAN SEBASTIAN', '8-2', 'Taller B', 'activo'),
('CERDAS BARBOZA JEIKEL JESUS', '8-2', 'Taller B', 'activo'),
('CUNNINGHAM ALVARADO SHARESSE', '8-2', 'Taller B', 'activo'),
('DURAN NAVARRO AXEL (RMA)', '8-2', 'Taller B', 'activo'),
('JIMENEZ MADRIGAL NICOLE', '8-2', 'Taller B', 'activo'),
('JIMENEZ MONTOYA ANDERSON', '8-2', 'Taller B', 'activo'),
('JIMENEZ SANCHEZ GABRIEL ALONSO', '8-2', 'Taller B', 'activo'),
('PEREZ CHACON KEICHEL', '8-2', 'Taller B', 'activo'),
('QUESADA CHINCHILLA SEBASTIAN', '8-2', 'Taller B', 'activo'),
('ROMAN SOLANO SARA ELIZABETH', '8-2', 'Taller B', 'activo'), -- ('SOLANO ABARCA MATHIAS ISAAC', '8-2', 'Taller B', 'activo'), -- aparece en ambos talleres
('SOLANO BRENES ASHLEY NAOMI', '8-2', 'Taller B', 'activo');


-- Sección 8-3 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('AGUILAR AMADOR MARIA ANGEL', '8-3', 'Taller A', 'activo'),
('ALFARO MARTINEZ VALERIA CARMEN', '8-3', 'Taller A', 'activo'),
('ARAYA LOPEZ ANTHWAN YARIEL', '8-3', 'Taller A', 'activo'),
('BARQUERO RUIZ YERLING VALERIA', '8-3', 'Taller A', 'activo'),
('BRENES QUIROS DERECK LORENZO', '8-3', 'Taller A', 'activo'),
('CASTILLO ARAYA DANIEL ALEJANDRO', '8-3', 'Taller A', 'activo'),
('CERDAS ARIAS KEICY MARIAM', '8-3', 'Taller A', 'activo'),
('CHINCHILLA BARQUERO DANYELI', '8-3', 'Taller A', 'activo'),
('DIAZ CHAVARRIA IAN CALEB', '8-3', 'Taller A', 'activo'),
('FONSECA FLORES WYATT STYFF', '8-3', 'Taller A', 'activo'),
('HERNANDEZ SOLANO YEILAN', '8-3', 'Taller A', 'activo'),
('JIMENEZ BARQUERO LESLY KIARA', '8-3', 'Taller A', 'activo'),
('MONTOYA RAMIREZ FRANDER ELIAS', '8-3', 'Taller A', 'activo'),
('MONTOYA SOLANO MATHIAS GABRIEL', '8-3', 'Taller A', 'activo'),
('MORA MONTERO KIANNY', '8-3', 'Taller A', 'activo'),
('VARGAS CALDERON TIFFANY SAMANTHA', '8-3', 'Taller A', 'activo');

-- Sección 8-3 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('AGUILAR SALAZAR JACKSELY (RMA)', '8-3', 'Taller B', 'activo'),
('AGUILAR CORDERO KISHA', '8-3', 'Taller B', 'activo'),
('ALVAREZ MOYA JUNIOR', '8-3', 'Taller B', 'activo'),
('CASTILLO MILLER ANDRES JOSUE', '8-3', 'Taller B', 'activo'),
('CASTILLO MOLINA SOL MARIA', '8-3', 'Taller B', 'activo'),
('CAVALLINI MOLINA LEONARDO', '8-3', 'Taller B', 'activo'),
('CERDAS CAMPOS GABRIEL JOSIAS', '8-3', 'Taller B', 'activo'),
('CERDAS TORRES MARIANGEL', '8-3', 'Taller B', 'activo'),
('CHAVES QUIRÓS DAVID', '8-3', 'Taller B', 'activo'),
('COTO FIGUEROA EMMANUEL', '8-3', 'Taller B', 'activo'),
('DIAZ MADÍZ BAYRON', '8-3', 'Taller B', 'activo'),
('LOPEZ MENDEZ ISAAC', '8-3', 'Taller B', 'activo'),
('MASIS PEREZ ALLAN IGNACIO', '8-3', 'Taller B', 'activo'),
('QUIROS CASCANTE JONATHAN', '8-3', 'Taller B', 'activo'),
('QUIROS PORRAS DULCE MARIA', '8-3', 'Taller B', 'activo'),
('VIQUEZ BRENES MARIAM PAULINA', '8-3', 'Taller B', 'activo');


-- Sección 8-4 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ABARCA BARQUERO DYLAN', '8-4', 'Taller A', 'activo'),
('ALVARES ROSAS SEBASTIAN', '8-4', 'Taller A', 'activo'),
('ARANA SAENZ IGNACIO', '8-4', 'Taller A', 'activo'),
('CALDERON SERRANO VALENTINA', '8-4', 'Taller A', 'activo'),
('INCES ZELEDON KEISY DANIELA', '8-4', 'Taller A', 'activo'),
('LOAIZA PEREIRA ISIS DAYAN', '8-4', 'Taller A', 'activo'),
('MOYA PEÑA MARIPAZ', '8-4', 'Taller A', 'activo'),
('NAVARRO CISNEROS AILYN TATIANA', '8-4', 'Taller A', 'activo'),
('QUIROS RIVERA MARISOL NATHALIA', '8-4', 'Taller A', 'activo'),
('RIVERA CALDERON BRYAN JESUS', '8-4', 'Taller A', 'activo'),
('RODRIGUEZ RAMOS NICOLE ARIADNA', '8-4', 'Taller A', 'activo'),
('ROJAS QUESADA CLAUDIA', '8-4', 'Taller A', 'activo'),
('ROJAS ROJAS SHEILYN JAZMIN', '8-4', 'Taller A', 'activo'),
('ROMAN RIOS MARCELO', '8-4', 'Taller A', 'activo'),
('SAENZ RIVERA MANGEL SEBASTIAN', '8-4', 'Taller A', 'activo'),
('TERCERO SERRANO ISABELLA', '8-4', 'Taller A', 'activo');

-- Sección 8-4 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO CORDERO DYLAN JOSUE', '8-4', 'Taller B', 'activo'),
('ALVARADO CORRALES BRIANNA MELISSA', '8-4', 'Taller B', 'activo'),
('ASTORGA ALVARADO ANGEL ISAAC', '8-4', 'Taller B', 'activo'),
('BRENES VINDAS APRIL DAHIAN', '8-4', 'Taller B', 'activo'),
('CASTRO SOJO ALEXIS RODRIGO', '8-4', 'Taller B', 'activo'),
('DANNENBERGER SOLANO JAZLYN', '8-4', 'Taller B', 'activo'),
('FALLAS BONILLA MARIEL', '8-4', 'Taller B', 'activo'),
('FERNANDEZ MOYA MATHIAS', '8-4', 'Taller B', 'activo'),
('FONSECA QUIROS DERECK DANIEL', '8-4', 'Taller B', 'activo'),
('RAMIREZ IRAHETA DENNIS ANTONIO', '8-4', 'Taller B', 'activo'),
('REYES TORRES CANDY JASLYN', '8-4', 'Taller B', 'activo'),
('RIVERA CERDAS ALANA', '8-4', 'Taller B', 'activo'),
('ROJAS REDONDO JUAN PABLO', '8-4', 'Taller B', 'activo'),
('SANCHEZ RAMIREZ IVERSSON', '8-4', 'Taller B', 'activo'),
('SANDOVAL FLORES VALERIN PAOLA', '8-4', 'Taller B', 'activo');


-- Sección 9-1 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Alvarado Solano Valentina', '9-1', 'Taller A', 'activo'),
('Barquero Chaves Daniel', '9-1', 'Taller A', 'activo'),
('Corrales Ramírez Gerald', '9-1', 'Taller A', 'activo'),
('Coto Bejarano Anderson', '9-1', 'Taller A', 'activo'),
('Duarte Fonseca Caleb', '9-1', 'Taller A', 'activo'),
('Esquivel Martínez David', '9-1', 'Taller A', 'activo'),
('Hernández Pérez Kyle', '9-1', 'Taller A', 'activo'),
('Méndez Ríos Camila', '9-1', 'Taller A', 'activo'),
('Monge Araya Hillary', '9-1', 'Taller A', 'activo'),
('Reyes Soto Erick', '9-1', 'Taller A', 'activo'),
('Rodríguez Rodríguez Valeria', '9-1', 'Taller A', 'activo'),
('Sánchez Leitón Mariangel', '9-1', 'Taller A', 'activo'),
('Solano Campos Santiago', '9-1', 'Taller A', 'activo'),
('Solano Chacón Brandon', '9-1', 'Taller A', 'activo'),
('Zepeda Calderón Dominic', '9-1', 'Taller A', 'activo');

-- Sección 9-1 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Alvarado Alvarado Juan Diego', '9-1', 'Taller B', 'activo'),
('Arce Solano Tifany', '9-1', 'Taller B', 'activo'),
('Cortes Granados Abigail', '9-1', 'Taller B', 'activo'),
('Calderón Barrantes Jose Gabriel', '9-1', 'Taller B', 'activo'),
('Fuentes Calderón Dereck', '9-1', 'Taller B', 'activo'),
('Guevara Moya Kevin', '9-1', 'Taller B', 'activo'),
('Leiva Loría Jorge Andrés', '9-1', 'Taller B', 'activo'),
('Meza Barquero Santiago', '9-1', 'Taller B', 'activo'),
('Quesada Sánchez Ashly', '9-1', 'Taller B', 'activo'),
('Quesada Serrano Evan', '9-1', 'Taller B', 'activo'),
('Rodríguez Sanabria Walter', '9-1', 'Taller B', 'activo'),
('Sanabria Roman Fiorella', '9-1', 'Taller B', 'activo'),
('Serrano Ramírez Lakhsimi', '9-1', 'Taller B', 'activo'),
('Zeledon Huertas Jeremie', '9-1', 'Taller B', 'activo');



-- Sección 9-2 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO RAMÍREZ RICARDO', '9-2', 'Taller A', 'activo'),
('ARAYA MEOÑO ANDERSON', '9-2', 'Taller A', 'activo'),
('CALDERÓN RAMÍREZ DANIEL', '9-2', 'Taller A', 'activo'),
('CHAVES TORRES NATALIA', '9-2', 'Taller A', 'activo'),
('CORTES CERDAS VALENTINA', '9-2', 'Taller A', 'activo'),
('MORALES FALLAS DYLANA', '9-2', 'Taller A', 'activo'),
('PALMA BRENES MATHIAS', '9-2', 'Taller A', 'activo'),
('PIMENTEL MORA ISMAEL', '9-2', 'Taller A', 'activo'),
('QUIRÓS FALLAS BRIANA', '9-2', 'Taller A', 'activo'),
('QUIRÓS SOLANO ASHLY', '9-2', 'Taller A', 'activo'),
('QUIRÓS MONTECINOS KRISTEL', '9-2', 'Taller A', 'activo'),
('RIVERA CALDERÓN EMERSON', '9-2', 'Taller A', 'activo'),
('SALAZAR SALAZAR ZIAN', '9-2', 'Taller A', 'activo'),
('SANABRIA BRENES BAYRON', '9-2', 'Taller A', 'activo'),
('SÁNCHEZ CALDERÓN MARÍA PAULA', '9-2', 'Taller A', 'activo');

-- Sección 9-2 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ABARCA BARQUERO ANDRÉS', '9-2', 'Taller B', 'activo'),
('AGUILAR CERDAS BRANDON', '9-2', 'Taller B', 'activo'),
('ACUÑA CAMPOS YERLAN', '9-2', 'Taller B', 'activo'),
('CEDEÑO CHAVES EZEQUIEL', '9-2', 'Taller B', 'activo'),
('CORRALES SÁNCHEZ FIORELLA', '9-2', 'Taller B', 'activo'),
('COTO VEGA TANIA', '9-2', 'Taller B', 'activo'),
('GÓMEZ ULATE NAZARETH', '9-2', 'Taller B', 'activo'),
('GRANADOS ARAYA HILLARY', '9-2', 'Taller B', 'activo'),
('GRANADOS VARGAS ESTEBAN', '9-2', 'Taller B', 'activo'),
('PEREIRA SANDÍ KESLER', '9-2', 'Taller B', 'activo'),
('RODRÍGUEZ VARGAS YIRET', '9-2', 'Taller B', 'activo'),
('SILES BENAVIDES ALLAN', '9-2', 'Taller B', 'activo'),
('UMAÑA MONTERO SOL', '9-2', 'Taller B', 'activo'),
('DURAN NAVARRO AXEL', '9-2', 'Taller B', 'activo');


-- Sección 9-3 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO SOLANO GAEL', '9-3', 'Taller A', 'activo'),
('CASTILLO ROMÁN KRISTEL', '9-3', 'Taller A', 'activo'),
('CESPEDES CASTILLO STEVEN', '9-3', 'Taller A', 'activo'),
('DURAN MATA HEYDAN', '9-3', 'Taller A', 'activo'),
('HERRERA MATA DENITXON', '9-3', 'Taller A', 'activo'),
('LEIVA BARAHONA MATHIAS', '9-3', 'Taller A', 'activo'),
('MERLO VEGA DOMINIC', '9-3', 'Taller A', 'activo'),
('PALACIOS ALVAREZ DERECK', '9-3', 'Taller A', 'activo'),
('PAZ ORTEGA EMELI', '9-3', 'Taller A', 'activo'),
('PICADO BRENES MARIEL', '9-3', 'Taller A', 'activo'),
('RAMÍREZ CHAVES IAN', '9-3', 'Taller A', 'activo'),
('RODRÍGUEZ RIVERA BRITANY', '9-3', 'Taller A', 'activo'),
('ROJAS QUIRÓS CRISTOFER', '9-3', 'Taller A', 'activo'),
('SOJO SÁNCHEZ MELANIE', '9-3', 'Taller A', 'activo'),
('ZUÑIGA HERNÁNDEZ APRIL', '9-3', 'Taller A', 'activo');

-- Sección 9-3 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('ALVARADO RODRÍGUEZ DANIEL', '9-3', 'Taller B', 'activo'),
('BEJARANO CASTRO JOSHUA', '9-3', 'Taller B', 'activo'),
('BONILLA BARRIENTOS ABIGAIL', '9-3', 'Taller B', 'activo'),
('BONILLA RAMÍREZ ANDERSON', '9-3', 'Taller B', 'activo'),
('CASTILLO ALFARO BRITANY', '9-3', 'Taller B', 'activo'),
('MATAMOROS NAVARRO SANTIAGO', '9-3', 'Taller B', 'activo'),
('OLIVARES INCES CARLOS', '9-3', 'Taller B', 'activo'),
('QUIRÓS CORTES ISMAEL', '9-3', 'Taller B', 'activo'),
('ROJAS AVALOS BRITHANNY', '9-3', 'Taller B', 'activo'),
('SÁNCHEZ CALDERÓN EITHAN', '9-3', 'Taller B', 'activo'),
('SÁNCHEZ CASTILLO MELANIE', '9-3', 'Taller B', 'activo'),
('SEGURA MORALES ANDERSON', '9-3', 'Taller B', 'activo'),
('UMAÑA SOLANO AMANDA', '9-3', 'Taller B', 'activo'),
('VARELA CASASOLA KEYLIN', '9-3', 'Taller B', 'activo');


-- Sección 9-4 - TALLER A
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Alfaro Pacheco Angel', '9-4', 'Taller A', 'activo'),
('Briones Coto Keiry', '9-4', 'Taller A', 'activo'),
('Castillo Cortes Carlos', '9-4', 'Taller A', 'activo'),
('Dannenberger Pereira Nixon', '9-4', 'Taller A', 'activo'),
('Gómez Soalno Aaron', '9-4', 'Taller A', 'activo'),
('Hidalgo Chacón Luis Alejandro', '9-4', 'Taller A', 'activo'),
('Méndez Alfaro Susan', '9-4', 'Taller A', 'activo'),
('Molina Vargas María Belén', '9-4', 'Taller A', 'activo'),
('Mora Meneses José Andrés', '9-4', 'Taller A', 'activo'),
('Rojas Redondo José Daniel', '9-4', 'Taller A', 'activo'),
('Serrano Barquero Bradley', '9-4', 'Taller A', 'activo'),
('Solano Barquero Jimena', '9-4', 'Taller A', 'activo'),
('Torres Alfaro Kiara', '9-4', 'Taller A', 'activo'),
('Villalta Mora Dilana', '9-4', 'Taller A', 'activo');

-- Sección 9-4 - TALLER B
INSERT INTO estudiantes (nombre, seccion, tipo_programa, estado) VALUES
('Acuña Campos Mauricio', '9-4', 'Taller B', 'activo'),
('Blanco Chaves Bianka', '9-4', 'Taller B', 'activo'),
('Delgado Coto Sebastian', '9-4', 'Taller B', 'activo'),
('Echeverría Brenes Justin', '9-4', 'Taller B', 'activo'),
('Granados Bonilla Haniel', '9-4', 'Taller B', 'activo'),
('Jara Morales Zoe', '9-4', 'Taller B', 'activo'),
('Jiménez Quesada Genesis', '9-4', 'Taller B', 'activo'),
('Leandro Valverde Reychel', '9-4', 'Taller B', 'activo'),
('Quesada Obando Andrey', '9-4', 'Taller B', 'activo'),
('Quirós Alvarez Jeremy', '9-4', 'Taller B', 'activo'),
('Salas Román José Pablo', '9-4', 'Taller B', 'activo'),
('Segura Duarte Danyer', '9-4', 'Taller B', 'activo'),
('Vargas Navarro Donoban', '9-4', 'Taller B', 'activo'),
('Vega Gonzalez Keisy', '9-4', 'Taller B', 'activo');

-- Sección 10-1 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALVAREZ RAMÍREZ VANESSA', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BIOLLEY TABORBA KEVIN', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BRENES QUESADA ANDY', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BRENES RODRÍGUEZ YURGEN', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('CUBERO MARTÍNEZ VINCENT', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('DELGADO ALFARO YADIEL', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('HERRERA ROJAS EMILY', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('MENDEZ SOLANO SEBASTIÁN', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('MEZA VASQUEZ SHERYL', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('NAVARRO VALVERDE FIORELLA', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('ROBLES CAMACHO KIARA', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('RODRIGUEZ RODRIGUEZ STEVEN', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('SANCHEZ CALDERON BYRON', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('SOJO ROMAN SANTIAGO', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('VEGA ZUÑIGA FABIO', '10-1', 'Especialidad', 'DESARROLLO WEB', 'activo');

-- Sección 10-1 - Especialidad: ELECTRÓNICA INDUSTRIAL
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('AGUILAR LOPEZ FRANCELLA NAOMY', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('ALVAREZ MOYA TRACY', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('ARAYA LOAIZA ANTHONY FABIÁN', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('BOGANTES CASCANTE BRYAN', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('BRENES ARAYA ARIEL ANDERSON', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CASTRO SOJO JIMENA', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CHAVES QUIROS SEBASTIAN', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CORDERO BRENES DIEGO', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('FONSECA ANGULO DERECK SEBASTIÁN', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MEZA MACHADO BRITHANY', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MADRIZ CERDAS SOFÍA', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('PÉREZ PÉREZ FABIOLA', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('RETANA CERVANTES KENDALL', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('RAMOS SOLANO MAGDIEL', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('RODRIGUEZ TORRES JIMENA', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('SALAS GÓMEZ NATANEL', '10-1', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo');


-- Sección 10-2 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALFARO GONZALEZ JESUS', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BONILLA MADRIGAL ZARETH', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('CAMPOS PEÑA AARON', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('CHACÓN DURAN JUSTIN', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('GUEVARA AGUILAR VALENTINA', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('HERRERA VINDAS DUGLAS', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('IROLA LOPEZ YERLAND', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('MOLINA MATAMOROS DIEGO', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('RAMIREZ COTO HILLARY', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('ROJAS CAMPOS EIDAN', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('SALAZAR AGUILERA SEBASTIAN', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('SILES PACHECO OXIEL', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('VEGA GOMEZ AXEL', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('LEITON PEREIRA DILAN', '10-2', 'Especialidad', 'DESARROLLO WEB', 'activo');

-- Sección 10-2 - Especialidad: GESTIÓN DE LA PRODUCCIÓN
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALFARO ORTEGA LEONARDO', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('BEJARANO CASTRO BRANDON', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('BRENES ABARCA BRITTANY', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('CHACÓN SANABRIA DANNA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MARTINEZ HERNANDEZ MAELNNY', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MENA BARRIENTOS KEILYN', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MIRANDA BRENES IGNACIO ALONSO', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MONTOYA GÓMEZ SHEYLA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('QUESADA HERNANDEZ DULCE MARÍA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('SOLANO CAMPOS REICHELL', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('SOLANO MORA AMANDA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('SEGURA QUIROS DILANA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('UMAÑA TORRES TIPHANY', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('VARELA RAMIREZ SOFÍA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('VANEGAS GAMBOA ASHLY VALESKA', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('VILLALTA BADILLA ELIAS', '10-2', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo');

-- Estudiante sin especialidad definida
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('VIVAS VENEGAS JAFET', '10-2', 'Especialidad', NULL, 'activo');

-- Sección 10-3 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALVARADO QUESADA JOSHUA', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('ARAYA MORALES MARIANA', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BRENES MEZA SANTIAGO', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('BRENES QUESADA NAOMI', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('CORELLA MONGE MEIVELYN', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('CORTES CASTILLO JOSUÉ', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('DURAN MATA CRISTIAN', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('GAMEZ ROQUE KEVIN', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('LOAIZA VARELA KENDALL', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('MEJIA URBINA MARIANA', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('MORA CORREA SANTIAGO', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('NAVARRO CALVO ANGEL', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('QUIROS SOLANO NAOMI', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('SOLANO GÓMEZ STIVEN', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('VIQUEZ BRENES TIRZA', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo'),
('VIVES PEREIRA SEBASTIÁN', '10-3', 'Especialidad', 'DESARROLLO WEB', 'activo');

-- Sección 10-3 - Especialidad: CONTABILIDAD
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ARAYA GÓMEZ MELANIE', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BRENES PICADO DANNA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('CERDAS BARQUERO FIORELLA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('CHINCHILLA PORTUGUEZ ARIELA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('DUARTE CERVANTES DIDIEL', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('DURÁN SANDOVAL CHANTAL', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('JIMENEZ SOLANO RIHANNA AIKALY', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MARTÍNEZ CHAVES ANGELITH SIBIANNY', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('RAMIREZ ALVAREZ ANETE', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SANCHEZ CARRILLO MARIANGEL', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SANCHEZ GARRO CAMILA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('ZUÑIGA AGUILAR KYARA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BARRANTES GAMBOA NATALY', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MORALES SEGURA FIORELLA', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SOLANO CASTRO ANDERSON', '10-3', 'Especialidad', 'CONTABILIDAD', 'activo');


-- Sección 10-4 - Especialidad: CONTABILIDAD
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('AGUILAR ALVARADO KEREN', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('AGUIRRE SANCHEZ JIMENA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('ALVARADO VEGA JEFFERSON', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('ALVARADO ZUÑIGA VICTORIA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('ASTUA CHAVES RANDY', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BARQUERO QUIROS DALLANA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BURKE GÓMEZ GENESIS', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('CALDERON ALPIZAR MARIA FIORELLA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('CAMPOS CORDERO VAYOLETH', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MAROTO BEJARANO SASHA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MENDEZ BRAVO SAMANTHA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MIRANDA MONTES ASHLY FIORELLA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('ROMERO DELGADO FIORELLA', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SANCHEZ PÉREZ JEREMY', '10-4', 'Especialidad', 'CONTABILIDAD', 'activo');

-- Sección 10-4 - Especialidad: ELECTRÓNICA INDUSTRIAL
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('BERROCAL RODRIGUEZ JANIL', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CHAVES TORRES JOHAN', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CORDOBA CHAVES ASHLY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('CORDOBA SOLANO FREDDY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('GAMEZ ROQUE STEVEN', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('GRANADOS CANTILLO DYLAN ANDRÉS', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('JIMENEZ MATA FERGIE', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('LOPEZ BEJARANO BRITANNY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MACHADO ARAYA JOHAN', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MARATO DELGADO ALLISON', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MARTINEZ GRANADOS CARLOS ANDREY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('MATAMOROS SOLANO SAIDT', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('RAMIREZ MOYA DANIELA', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('ROJAS UMAÑA MELANY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('RAMIREZ SOLANO MARIANGEL', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('SOTO MARIN ISMAEL', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('QUIROS FALLAS JEREMY', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo'),
('UMAÑA SOLANO DANIEL', '10-4', 'Especialidad', 'ELECTRÓNICA INDUSTRIAL', 'activo');


-- Sección 10-5 - Especialidad: CONTABILIDAD
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALEGRÍA MONTOYA ASHLY', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BRENES GRANADOS KEISY', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BRENES VARGAS ALEJANDRA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('BRAVO MORA JEIKEL', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('CALVO NAVARRO ANGELIN', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('DURAN LUNA DILANA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('DURAN GUILLEN ISABELLA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('FERNANDEZ LARA FRANCINY', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('LOAIZA RIVERA VALESKA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MADRIZ GONZALEZ MARIA JOSÉ', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('MONTOYA SEVILLA DAKEL DAVID', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SERRANO SEGURA ARIELA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SILES MIRANDA JIMENA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('SOLANO VASQUEZ VALLOLETH', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo'),
('TRAÑA BAUSTISTA DIANA ISABELLA', '10-5', 'Especialidad', 'CONTABILIDAD', 'activo');

-- Sección 10-5 - Especialidad: GESTIÓN DE LA PRODUCCIÓN
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('BRENES BRENES JIMENA', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('CASCANTE SOLANO BRITTANY', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('CHACON CASTILLO CRISTIAN', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('CORRALES CALDERON ESCARLET', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('CORTES GONZALEZ YASELL CAMILA', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('FONSECA CALDERON EINGEL', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('LEON SOLANO NILBRETH MARISSA', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MONDRAGÓN HERRERA ALLISON', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MONTERO MARTINEZ MEDELYN', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MONTOYA RAMIREZ FRANCELLA', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('MORA ROJAS RANDY', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('QUIROS SOLÍS JULIAN', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('RODRIGUEZ RODRIGUEZ HILLARY', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('SILESKY MONGE ASCHLY', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo'),
('VALDIVIA GONZALEZ DAVID', '10-5', 'Especialidad', 'GESTIÓN DE LA PRODUCCIÓN', 'activo');


-- Sección 11-1 - Especialidad: GESTIÓN DE LA PRODUCCIÓN
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Aguilar Calderón Angeles', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Alvarado Morales Erick', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Arias Alvarado Cristel', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Cerdas Ramírez Britany', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Cerdas Torres Kendal', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Gamboa Mata Yael', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Gonzalez Sanabria Fiorella', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Guillén Vallejo Kendall', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Herrera Madríz Kiara', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Madriz Meza Ronald Josué', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Mata Vargas Jeimy', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Monestel Gonzalez Fanny', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Navas Rojas Cesia', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Núñez Ramírez Jashley', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Ulloa Moraga Dana', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Valerín Brenes Kiara', '11-1', 'Especialidad', 'Gestión de la Producción', 'activo');

-- Sección 11-1 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Aljamal Chaves Kamila', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Alvarado Guillen Dylan', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Araya Rojas Jeremy', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Blanco Quirós Johan', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Brenes Fuentes Emily', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Brenes Leiva Jorshua', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Cascante Flores Yosef', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Gutierrez Chavarría Amanda', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Hidalgo Gonzalez Deivid', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Matamoros Leon Joseph', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Quesada Alvarado Genesis', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Rivera Madríz Aldierick', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Román Ríos Angelo', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Sanabria Roman Valentina', '11-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('Chaves Torres Johan (AD)', '11-1', 'Especialidad', 'Desarrollo Web', 'activo');


-- Sección 11-2 - Especialidad: CONTABILIDAD
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Barrantes Monge Jade Karina', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Brenes Fuentes Brandon', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Espinoza Fonseca Greivin', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Flores Núñez Cristian Isacc', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Fonseca Segura Sebastian', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Fuentes Calderón Marina Noelia', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Gómez Méndez Luis Sebastian', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Luna Cervantes Jacqueline', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Palacios Hernández Cristel', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Quirós Fallas Britanie', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Retana Gómez Anderson', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Rivas Martínez Ashly Samantha', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Segura Gómez Kristel', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Solano Torres Francella', '11-2', 'Especialidad', 'Contabilidad', 'activo'),
('Valverde Calderón Nazareth', '11-2', 'Especialidad', 'Contabilidad', 'activo');

-- Sección 11-2 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Alfaro Obando Jocksan', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Díaz Estrada Alex', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Jiménez Badilla Juan Pablo', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Martínez Pacheco Brithany', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Montoya Rojas Dilan', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Nuñez Rodríguez Jostin', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Otarola Rivera Marlon', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Quirós Acuña Ian', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Quirós Quesada Eidan', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Ramírez Brenes Francisco', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Rojas Araya Armando José', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Salguero Serrano Isac', '11-2', 'Especialidad', 'Desarrollo Web', 'activo'),
('Solano Delgado Martin', '11-2', 'Especialidad', 'Desarrollo Web', 'activo');


-- Sección 11-3 - Especialidad: ELECTRÓNICA
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Camacho Campos Arleth', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Camacho Rodríguez David', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Cordero Vilchez Joshua', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Coto Calderón Caleb', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Fallas Sibaja Joshua', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Madriz Brenes Dilan', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Meza Alvarado Jose Ignacio', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Morales Quesada Sebastian', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Porras Guzman Dalais', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Quesada Bejarano Mariana', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Retes Meza Reiner Niño', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Sanabria Mora Juan Pablo', '11-3', 'Especialidad', 'Electrónica', 'activo'),
('Solano Chacón Keylin', '11-3', 'Especialidad', 'Electrónica', 'activo');

-- Sección 11-3 - Especialidad: APLICACIONES MÓVILES
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Abarca Miranda Ariana', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Altenar Núñez Yorsheilyn', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('André Duarte Keilyn', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Barrantes Guillen Anthony', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Briones Coto Anderson', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Cordero Ulloa Sebastian', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Guzman Víquez Naomy', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Hernández Granados Jeaustin', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Herrera Rojas José Daniel', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Hidalgo Alvarado Avril', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Mora Duran Alexey', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Rojas Pérez Esteban', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Serrano Carballo Monserrat', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Vargas Calvo Ashlee', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo'),
('Quirós Falla Jeremy', '11-3', 'Especialidad', 'Aplicaciones Móviles', 'activo');


-- Sección 11-4 - Especialidad: GESTIÓN DE LA PRODUCCIÓN
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Alvarado Salas Dayana', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Alvarado Guillen Kendal', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Campos Corella Keilyn', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Fernández Camacho Dariana', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Hernández Ramírez Joycer', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Loaiza Fuentes Nathan', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Mora Fuentes Katherine', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Solano Abarca Jason', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo'),
('Torres Mora Axel', '11-4', 'Especialidad', 'Gestión de la Producción', 'activo');

-- Sección 11-4 - Especialidad: ELECTROMECÁNICA
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Acuña Castillo Dilan', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Alvarado Machado Sebastian', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Arroyo Hidalgo Tyra Fiorella', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Casasola Leon Melany', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Ceciliano Fernández Monserrath', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Fernandez Rojas Deylan', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Fonseca Solano Kristel', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Madríz Román Gabriel', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Rojas Mata Kendal', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Serrano Quirós Joshua Gabriel', '11-4', 'Especialidad', 'Electromecanica', 'activo'),
('Vega Reyes Dereck', '11-4', 'Especialidad', 'Electromecanica', 'activo');

-- Sección 11-4 - Especialidad: SECRETARIADO
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('Aguilar Alvarado María Celeste', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Aguilera Granados Alany', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Angulo Ramírez Isabel', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Angulo Segura Sharon', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Hernández Bermudez Mariangel', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Meza Cortes Michelle', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Quirós Porras Franciny', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Rivera Calderón Brithany', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Rodríguez Gómez Emanuel', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Rodríguez Molina Shalon', '11-4', 'Especialidad', 'Secretariado', 'activo'),
('Valverde Vargas Jimena', '11-4', 'Especialidad', 'Secretariado', 'activo');


-- Sección 12-1 - Especialidad: DESARROLLO WEB
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('CUBERO CHAVARRÍA GABRIELA', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('DUARTE MOLINA LUIS ALONSO', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('FALLAS CASTRO ANGEL ABAHT', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('MARTINEZ CORTES HILLARY', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('MORA ARAYA MARCOLFO JOSUE', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('PÉREZ CALVO JEAN PAUL', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('QUESADA SERRANO IAN JOSUE', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('RAMIREZ SOLANO AXELL MANUEL', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('SANCHEZ CALDERON AXEL EDGARDO', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('SANCHEZ FONSECA MONSERRATH', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('SOLANO SOLANO SEBASTIAN', '12-1', 'Especialidad', 'Desarrollo Web', 'activo'),
('SOLIS PORRAS ERICK JESUS', '12-1', 'Especialidad', 'Desarrollo Web', 'activo');

-- Sección 12-1 - Especialidad: GESTIÓN DE LA PRODUCCIÓN
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('BRENES SOLANO FIORELA', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('CHAVERRI HERNANDEZ MARÍA CELESTE', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('CHINCHILLA BARBOZA MICHELLE', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('ESTRADA RODRIGUEZ SHEVONY', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('FERNANDEZ ROJAS FABIOLA', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('PEÑA PEREZ VALENTINA', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('PEREIRA SOLIS NATASHA', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('QUIROS MORALES PAOLA VALERIA', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('RAMIREZ GRANADOS BRITHANY', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo'),
('SERRANO ARAYA CRISTOPHER', '12-1', 'Especialidad', 'Gestión de la Producción', 'activo');

-- Sección 12-1 - Especialidad: ELECTRÓNICA
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('BRENES SOLANO RACHEL VALERIA', '12-1', 'Especialidad', 'Electronica', 'activo'),
('CAMPOS SANCHEZ LUIS DIEGO', '12-1', 'Especialidad', 'Electronica', 'activo'),
('CERDAS UMAÑA CRISTOPHER', '12-1', 'Especialidad', 'Electronica', 'activo'),
('GONZALEZ GOMEZ STEPHANIE NAOMI', '12-1', 'Especialidad', 'Electronica', 'activo'),
('MONTIEL GAMBOA KAROLAN', '12-1', 'Especialidad', 'Electronica', 'activo'),
('PORRAS CUBERO LEYBER', '12-1', 'Especialidad', 'Electronica', 'activo'),
('QUESADA NUÑEZ HILARY', '12-1', 'Especialidad', 'Electronica', 'activo'),
('SANCHEZ AGUIRREZ STEVEN KALELL', '12-1', 'Especialidad', 'Electronica', 'activo'),
('SOLANO RAMIREZ LEIDY MARCELA', '12-1', 'Especialidad', 'Electronica', 'activo');


-- Sección 12-2 - Especialidad: DESARROLLO SOFTWARE
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('ALFARO COTO ASHLY VALERIA', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('ALVAREZ ROSAS NORBET', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('CABEZAS BARRANTES FIORELLA', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('CHAVES COTO FERNANDO', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('CORDERO RAMIREZ BRANDON', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('GOMEZ QUIROS MARIELA', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('GRANADOS CORDERO KEILYN NOELIA', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('GUTIERREZ BRIONES CHRISTOPHER', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('MATA CORDERO AARON DANIEL', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('RODRIGUEZ GOMEZ JOSHUA', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('ROJAS GOMEZ MARIO HUMBERTO', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('SOLANO CHAVES KEVIN', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('VALVERDE RODRIGUEZ DELIER JOHED', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('VEGA CALDERÓN JOAN ANDRES', '12-2', 'Especialidad', 'Desarrollo Software', 'activo'),
('VÍQUEZ RAMÍREZ TAYRON', '12-2', 'Especialidad', 'Desarrollo Software', 'activo');

-- Sección 12-2 - Especialidad: SECRETARIADO
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('BARQUERO MORALES ANYELIN', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('BARRIENTOS VASQUEZ ASHLEY', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('BONILLA JIMENEZ SOFIA', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('BONILLA JIMENEZ SUSANA', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('CORDERO SERRANO JEUDY', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('FERNANDEZ CAMACHO EMILY', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('GONZALEZ GUTIERREZ EMILY', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('QUESADA ALVARADO DIANA PAOLA', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('QUIROS SOTO RASHANY', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('VIVES PEREIRA MARIANA VALERIA', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('ZUÑIGA CASTILLO ANGIE PAOLA', '12-2', 'Especialidad', 'Secretariado', 'activo'),
('ZUÑIGA SEGURA BIANCA', '12-2', 'Especialidad', 'Secretariado', 'activo');


-- Sección 12-3 - Especialidad: CONTABILIDAD
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('AGUIRRE VIQUEZ AMBER CRISTIN', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('BEJARANO SANCHEZ BRANDON', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('BRENES AGUILAR BRIAN ROLANDO', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('CERDAS RAMIREZ IAN KALED', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('CORDERO CORDOBA ARTURO', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('CUEVAS ULLOA ALEXANDRA MARIA', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('LORIA LEIVA SEBASTIAN', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('MARTINEZ CORRALES KAROL YURITZA', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('QUESADA NUÑEZ EDUARDO', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('SANDINO MARTINEZ MERARI ESTHER', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('ULLOA CASTRO LEIDY LAURA', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('VARGAS CUBILLO BRITANY', '12-3', 'Especialidad', 'Contabilidad', 'activo'),
('VARGAS MONTERO CRISTAL LUCIA', '12-3', 'Especialidad', 'Contabilidad', 'activo');

-- Sección 12-3 - Especialidad: ELECTROMECANICA
INSERT INTO estudiantes (nombre, seccion, tipo_programa, especialidad, estado) VALUES
('AVILES PICADO DILAN FABRICIO', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('BONILLA BARRIENTOS MELANIE ANDREA', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('CHAVES CHAVES JOSHUA ALBERTO', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('GAMBOA LOAICIGA DULCE MARIA', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('HERNANDEZ ALFARO DYLAN IGNACIO', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('LORIA BLANCO ERICK', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('MEZA CORTES BYRON ESTEBAN', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('MONDRAGON VARGAS MAIKEL', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('OBANDO ALVARADO GABRIEL', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('QUESADA SOLANO LUIS IGNACIO', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('SMITH JARQUIN ANDREY', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('SOLANO CALDERÓN MATHEW ANDREY', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('SOLANO GRANADOS WILLIAM DE JESUS', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('TRAÑA BAUTISTA LENIN', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('WU LEANDRO KEVIN', '12-3', 'Especialidad', 'Electromecanica', 'activo'),
('ZELEDON MENDEZ GERALD SEBASTIAN', '12-3', 'Especialidad', 'Electromecanica', 'activo');


-- Administración actualizada (ID desde 4001 en adelante)
INSERT INTO usuarios (id, nombre, rol, materia, ubicacion_id) VALUES
(4001, 'Vargas Calderón Anabel', 'Administración', NULL, NULL),
(4002, 'Loria Brenes Nelson', 'Administración', NULL, NULL),
-- (1003, 'Molina Araya Luis') → pasa a coordinador
-- (1004, 'Munguía Martínez Gloria') → pasa a coordinador
(4003, 'Sanabria Araya Paola', 'Administración', NULL, NULL),
(4004, 'Umaña Vega Karol', 'Administración', NULL, NULL),
(4005, 'Navarro Cordero Yerlin', 'Administración', NULL, NULL),
(4006, 'Quesada Villalta Marcia', 'Administración', NULL, NULL),
(4007, 'Méndez Morales Luis Alejandro', 'Administración', NULL, NULL);



-- Docentes actualizados (ID desde 5001 en adelante)
INSERT INTO usuarios (id, nombre, rol, materia) VALUES
(5001, 'Bonilla Brenes Anyolet', 'Docente', 'Contabilidad'),
(5002, 'Vargas Elizondo Marisol', 'Docente', 'Contabilidad'),
(5003, 'Chávez Garita Dorian', 'Docente', 'Contabilidad'),
(5004, 'Torres Quirós Dagoberto', 'Docente', 'Taller'),
(5005, 'Campos Fernández Zeidy', 'Docente', 'Taller'),
(5006, 'Vásquez Solano Kattia', 'Docente', 'Secretariado'),
(5007, 'Brenes Moya Rebeca', 'Docente', 'Secretariado'),
(5008, 'Abarca Valverde Christian', 'Docente', 'Informática'),
(5009, 'Camacho Cambronero Olman', 'Docente', 'Informática Software'),
(5010, 'Estrada Coto Dahianna', 'Docente', 'Taller Informática'),
(5011, 'Morales Rocha Kristian', 'Docente', 'Informática Software'),
(5012, 'Batista Castillo Alex', 'Docente', 'Informática'),
(5013, 'Román Román Andrey', 'Docente', 'Informática'),
(5014, 'Valverde Fernández Eduardo', 'Docente', 'Dibujo Artístico'),
(5015, 'Marín Villarreal Vanessa', 'Docente', 'PEI y Cooperativismo'),
(5016, 'Roque Rojas Bryan Josué', 'Docente', 'PEI'),
(5017, 'Zúñiga Madrigal Carlos', 'Docente', 'Informática Software'),
(5018, 'Abarca Reyes Jonathan', 'Docente', 'Electrónica Industrial'),
(5019, 'Alvarado Azofeifa Mauricio', 'Docente', 'Electromecánica'),
(5020, 'Castillo Noguera Manuel', 'Docente', 'Electromecánica'),
(5021, 'Morera Soto Ronald', 'Docente', 'Electromecánica'),
(5022, 'Robles Tencio Carlos', 'Docente', 'Electromecánica'),
(5023, 'Rosales Solano Randall', 'Docente', 'Electrónica'),
(5024, 'Guzmán Valverde Catalina', 'Docente', 'Dibujo Técnico'),
(5025, 'Mora Mora Claribeth', 'Docente', 'Taller Animaciones Cocina'),
(5026, 'Gómez Retana Ericka', 'Docente', 'Productividad y Calidad'),
(5027, 'Ramírez Alvarado Leonardo', 'Docente', 'Producción y Calidad'),
(5028, 'Rojas Mata Paula', 'Docente', 'Producción y Calidad'),
(5029, 'Martínez Morales David', 'Docente', 'Inglés'),
(5030, 'Elizondo Camacho Alejandra', 'Docente', 'Inglés'),
(5031, 'Alvarado Rivera Nikole Manuelita', 'Docente', 'Inglés'),
(5032, 'Céspedes Brenes Braulio', 'Docente', 'Inglés'),
(5033, 'Jiménez Araya Catalina', 'Docente', 'Inglés'),
(5034, 'Sánchez Solano Estefanny', 'Docente', 'Inglés'),
(5035, 'Rodríguez Cubillo Marjorie', 'Docente', 'Inglés'),
(5036, 'Villalobos Brenes Carolina', 'Docente', 'Inglés'),
(5037, 'Arce Dormond Melissa', 'Docente', 'Inglés');


-- Coordinadores actualizados (ID desde 6001)
INSERT INTO usuarios (id, nombre, rol, materia, ubicacion_id) VALUES
(6001, 'Coordinador General 1', 'Coordinador', NULL, NULL),
(6002, 'Coordinador General 2', 'Coordinador', NULL, NULL),
(6003, 'Molina Araya Luis', 'Coordinador', NULL, NULL),
(6004, 'Munguía Martínez Gloria', 'Coordinador', NULL, NULL);


-- Nuevos Vigilantes (ID desde 7001)
INSERT INTO usuarios (id, nombre, rol, materia, ubicacion_id) VALUES
(7001, 'Araya Araya Yoryana', 'Vigilante', NULL, NULL),
(7002, 'Fonseca Mejía Julián', 'Vigilante', NULL, NULL),
(7003, 'Hidalgo Quesada José Luis', 'Vigilante', NULL, NULL),
(7004, 'Rojas Vargas María del Rocío', 'Vigilante', NULL, NULL),
(7005, 'Calvo Solano Eddier', 'Vigilante', NULL, NULL);






-- 🏫 Pabellón 2
INSERT INTO ubicaciones (id, nombre) VALUES
('P2_AULA_5', 'Aula 5 - Pabellón 2'),
('P2_AULA_6', 'Aula 6 - Pabellón 2'),
('P2_AULA_7', 'Aula 7 - Pabellón 2'),
('P2_AULA_8', 'Aula 8 - Pabellón 2'),
('P2_AULA_9', 'Aula 9 - Pabellón 2'),
('P2_AULA_10', 'Aula 10 - Pabellón 2'),
('P2_AULA_11', 'Aula 11 - Pabellón 2');

-- 🏫 Pabellón 3
INSERT INTO ubicaciones (id, nombre) VALUES
('P3_AULA_13', 'Aula 13 - Pabellón 3'),
('P3_AULA_14', 'Aula 14 - Pabellón 3'),
('P3_AULA_15B', 'Aula 15-B - Pabellón 3'),
('P3_AULA_16', 'Aula 16 - Pabellón 3'),
('P3_AULA_17', 'Aula 17 - Pabellón 3'),
('P3_AULA_18', 'Aula 18 - Pabellón 3');

-- 🏫 Pabellón 4
INSERT INTO ubicaciones (id, nombre) VALUES
('P4_AULA_21', 'Aula 21 - Pabellón 4'),
('P4_AULA_27', 'Aula 27 - Pabellón 4'),
('P4_AULA_28', 'Aula 28 - Pabellón 4'),
('P4_SALA_PROFES', 'Sala de Profesores - Pabellón 4');

-- 🏫 Pabellón 5 (Especialidades ED 1–6)
INSERT INTO ubicaciones (id, nombre) VALUES
('P5_ED_1', 'ED 1 - Pabellón 5'),
('P5_ED_2', 'ED 2 - Pabellón 5'),
('P5_ED_3', 'ED 3 - Pabellón 5'),
('P5_ED_4', 'ED 4 - Pabellón 5'),
('P5_ED_5', 'ED 5 - Pabellón 5'),
('P5_ED_6', 'ED 6 - Pabellón 5');

-- 🏫 Pabellón 6 (Especialidades ED 7–12)
INSERT INTO ubicaciones (id, nombre) VALUES
('P6_ED_7', 'ED 7 - Pabellón 6'),
('P6_ED_8', 'ED 8 - Pabellón 6'),
('P6_ED_9', 'ED 9 - Pabellón 6'),
('P6_ED_10', 'ED 10 - Pabellón 6'),
('P6_ED_11', 'ED 11 - Pabellón 6'),
('P6_ED_12', 'ED 12 - Pabellón 6');

-- 🏫 Pabellón 7
INSERT INTO ubicaciones (id, nombre) VALUES
('P7_AULA_24', 'Aula 24 - Pabellón 7'),
('P7_AULA_25', 'Aula 25 - Pabellón 7'),
('P7_AULA_26', 'Aula 26 - Pabellón 7'),
('P7_AULA_27', 'Aula 27 - Pabellón 7'),
('P7_AULA_28', 'Aula 28 - Pabellón 7'),
('P7_AULA_29', 'Aula 29 - Pabellón 7'),
('P7_AULA_30', 'Aula 30 - Pabellón 7'),
('P7_AULA_31', 'Aula 31 - Pabellón 7');

-- 🏢 Administración
INSERT INTO ubicaciones (id, nombre) VALUES
('ADM_DIRECCION', 'Dirección'),
('ADM_ORIENTACION', 'Orientación'),
('ADM_SALA_1', 'Sala de Reuniones #1'),
('ADM_JUNTA', 'Junta Administrativa');

-- 📚 Biblioteca
INSERT INTO ubicaciones (id, nombre) VALUES
('BIBLIOTECA', 'Biblioteca');

-- 🚻 Baño
INSERT INTO ubicaciones (id, nombre) VALUES
('BANO_GENERAL', 'Baño General');

-- 🔁 Otros puntos clave opcionales
INSERT INTO ubicaciones (id, nombre) VALUES
('ENTRADA', 'Entrada Principal'),
('COMEDOR', 'Comedor Estudiantil');


-- Usuarios Registro Comedor (para emisión de tiquetes)
INSERT INTO usuarios (id, nombre, rol, materia, ubicacion_id) VALUES
(8001, 'Com1', 'Comedor', NULL, 'COMEDOR'),
(8002, 'Com2', 'Comedor', NULL, 'COMEDOR'),
(8003, 'Com3', 'Comedor', NULL, 'COMEDOR'),
(8004, 'Com4', 'Comedor', NULL, 'COMEDOR'),
(8005, 'Com5', 'Comedor', NULL, 'COMEDOR');



USE asistencia_qr;

SELECT * FROM asistencia;
SELECT * FROM usuarios;
SELECT * FROM estudiantes;
SELECT * FROM tickets_comedor;
SELECT * FROM ubicaciones;
SELECT * FROM salidas_autorizadas;
SELECT * FROM estudiantes WHERE id='73';



