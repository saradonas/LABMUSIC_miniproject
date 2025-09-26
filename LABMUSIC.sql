-- Crear base de datos
DROP DATABASE IF EXISTS streaming_musical;
CREATE DATABASE streaming_musical;
USE streaming_musical;

-- Tabla usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    pais VARCHAR(50),
    fecha_registro DATE NOT NULL
);

-- Tabla planes
CREATE TABLE planes (
    id_plan INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    precio DECIMAL(6,2) NOT NULL,
    descripcion VARCHAR(200)
);

-- Tabla suscripciones
CREATE TABLE suscripciones (
    id_suscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_plan INT,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    estado VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_plan) REFERENCES planes(id_plan)
);

-- Tabla artistas
CREATE TABLE artistas (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(50),
    genero_principal VARCHAR(50)
);

-- Tabla albumes
CREATE TABLE albumes (
    id_album INT AUTO_INCREMENT PRIMARY KEY,
    id_artista INT,
    titulo VARCHAR(100) NOT NULL,
    fecha_lanzamiento DATE,
    genero VARCHAR(50),
    FOREIGN KEY (id_artista) REFERENCES artistas(id_artista)
);

-- Tabla canciones
CREATE TABLE canciones (
    id_cancion INT AUTO_INCREMENT PRIMARY KEY,
    id_album INT,
    titulo VARCHAR(100) NOT NULL,
    duracion TIME NOT NULL,
    reproducciones INT DEFAULT 0,
    FOREIGN KEY (id_album) REFERENCES albumes(id_album)
);

-- Tabla playlists
CREATE TABLE playlists (
    id_playlist INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    nombre VARCHAR(100) NOT NULL,
    fecha_creacion DATE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

-- Tabla intermedia playlist_canciones (relación N:M)
CREATE TABLE playlist_canciones (
    id_playlist INT,
    id_cancion INT,
    PRIMARY KEY (id_playlist, id_cancion),
    FOREIGN KEY (id_playlist) REFERENCES playlists(id_playlist),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- Tabla historial de reproducción
CREATE TABLE historial (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_reproduccion DATETIME NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);

-- Tabla likes
CREATE TABLE likes (
    id_like INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_cancion INT,
    fecha_like DATE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_cancion) REFERENCES canciones(id_cancion)
);





USE streaming_musical;


-- Insertar usuarios
INSERT INTO usuarios (nombre, email, pais, fecha_registro) VALUES
('Ana Gómez', 'ana.gomez@example.com', 'España', '2023-01-15'),
('Luis Pérez', 'luis.perez@example.com', 'Argentina', '2023-02-10'),
('María López', 'maria.lopez@example.com', 'México', '2023-03-05'),
('Carlos Sánchez', 'carlos.sanchez@example.com', 'Chile', '2023-04-20'),
('Lucía Fernández', 'lucia.fernandez@example.com', 'Colombia', '2023-05-12'),
('Jorge Rivas', 'jorge.rivas@example.com', 'Perú', '2023-06-25'),
('Sofía Martínez', 'sofia.martinez@example.com', 'Uruguay', '2023-07-30'),
('Diego Ramírez', 'diego.ramirez@example.com', 'Ecuador', '2023-08-18'),
('Elena Torres', 'elena.torres@example.com', 'Venezuela', '2023-09-29'),
('Miguel Castillo', 'miguel.castillo@example.com', 'Bolivia', '2023-10-03'),
('Paula Cruz', 'paula.cruz@example.com', 'Paraguay', '2023-10-20'),
('Ricardo Morales', 'ricardo.morales@example.com', 'Honduras', '2023-11-11'),
('Gloria Díaz', 'gloria.diaz@example.com', 'Guatemala', '2023-12-05'),
('Fernando Ruiz', 'fernando.ruiz@example.com', 'Costa Rica', '2024-01-15'),
('Isabel Navarro', 'isabel.navarro@example.com', 'Panamá', '2024-02-01');

-- Insertar planes
INSERT INTO planes (nombre, precio, descripcion) VALUES
('Básico', 5.99, 'Acceso limitado con anuncios'),
('Estándar', 9.99, 'Acceso completo sin anuncios'),
('Premium', 14.99, 'Acceso completo, sin anuncios y calidad HD'),
('Familiar', 19.99, 'Acceso para hasta 5 usuarios'),
('Estudiante', 4.99, 'Descuento para estudiantes'),
('Invierno', 6.99, 'Promoción invierno'),
('Verano', 7.99, 'Promoción verano'),
('Anual Básico', 59.99, 'Pago anual plan Básico'),
('Anual Premium', 149.99, 'Pago anual plan Premium'),
('Mensual Pro', 24.99, 'Plan profesional'),
('Corporativo', 49.99, 'Plan para empresas'),
('Día Festivo', 0.99, 'Promoción por día festivo'),
('Solo audio', 3.99, 'Solo streaming de audio'),
('Solo video', 6.99, 'Solo streaming de video'),
('Paquete mixto', 29.99, 'Audio y video combinado');

-- Insertar suscripciones
INSERT INTO suscripciones (id_usuario, id_plan, fecha_inicio, fecha_fin, estado) VALUES
(1, 2, '2024-01-01', '2024-06-30', 'activa'),
(2, 3, '2023-12-15', NULL, 'activa'),
(3, 1, '2023-11-20', '2024-05-20', 'finalizada'),
(4, 4, '2024-03-10', NULL, 'activa'),
(5, 2, '2024-02-01', '2024-08-01', 'finalizada'),
(6, 5, '2024-04-15', NULL, 'activa'),
(7, 3, '2024-05-05', NULL, 'activa'),
(8, 1, '2023-09-01', '2024-03-01', 'finalizada'),
(9, 4, '2023-10-10', '2024-04-10', 'finalizada'),
(10, 2, '2024-06-01', NULL, 'activa'),
(11, 1, '2024-07-10', NULL, 'activa'),
(12, 3, '2023-08-20', '2024-02-20', 'finalizada'),
(13, 2, '2023-07-15', NULL, 'activa'),
(14, 4, '2024-01-01', '2024-07-01', 'finalizada'),
(15, 5, '2024-03-11', NULL, 'activa');

-- Insertar artistas
INSERT INTO artistas (nombre, pais, genero_principal) VALUES
('Los Ángeles Azules', 'México', 'Cumbia'),
('Shakira', 'Colombia', 'Pop'),
('Bad Bunny', 'Puerto Rico', 'Reguetón'),
('Adele', 'Reino Unido', 'Pop'),
('Coldplay', 'Reino Unido', 'Rock'),
('J Balvin', 'Colombia', 'Reguetón'),
('Rosalía', 'España', 'Flamenco'),
('Maluma', 'Colombia', 'Reguetón'),
('The Weeknd', 'Canadá', 'R&B'),
('Beyoncé', 'EE. UU.', 'Pop'),
('Ed Sheeran', 'Reino Unido', 'Pop'),
('Karol G', 'Colombia', 'Reguetón'),
('Luis Fonsi', 'Puerto Rico', 'Pop'),
('Daddy Yankee', 'Puerto Rico', 'Reguetón'),
('Ariana Grande', 'EE. UU.', 'Pop');

-- Insertar albumes
INSERT INTO albumes (id_artista, titulo, fecha_lanzamiento, genero) VALUES
(1, 'Cómo te voy a olvidar', '1996-03-20', 'Cumbia'),
(2, '¿Dónde están los ladrones?', '1998-09-29', 'Pop'),
(3, 'YHLQMDLG', '2020-02-29', 'Reguetón'),
(4, '25', '2015-11-20', 'Pop'),
(5, 'A Head Full of Dreams', '2015-12-04', 'Rock'),
(6, 'Colores', '2020-03-19', 'Reguetón'),
(7, 'El Mal Querer', '2018-11-02', 'Flamenco'),
(8, '11:11', '2019-05-17', 'Reguetón'),
(9, 'After Hours', '2020-03-20', 'R&B'),
(10, 'Lemonade', '2016-04-23', 'Pop'),
(11, 'Divide', '2017-03-03', 'Pop'),
(12, 'KG0516', '2021-03-25', 'Reguetón'),
(13, 'Vida', '2019-02-01', 'Pop'),
(14, 'Barrio Fino', '2004-07-13', 'Reguetón'),
(15, 'Positions', '2020-10-30', 'Pop');

-- Insertar canciones
INSERT INTO canciones (id_album, titulo, duracion, reproducciones) VALUES
(1, 'Cómo te voy a olvidar', '00:03:50', 1500000),
(2, 'Inevitable', '00:04:06', 2500000),
(3, 'Safaera', '00:05:04', 3000000),
(4, 'Hello', '00:04:55', 4000000),
(5, 'Adventure of a Lifetime', '00:04:23', 3500000),
(6, 'Rojo', '00:03:21', 1800000),
(7, 'Malamente', '00:03:41', 2200000),
(8, 'HP', '00:03:10', 1900000),
(9, 'Blinding Lights', '00:03:22', 5000000),
(10, 'Formation', '00:03:26', 2750000),
(11, 'Shape of You', '00:03:53', 6200000),
(12, 'Tusa', '00:03:20', 2800000),
(13, 'Despacito', '00:03:48', 7000000),
(14, 'Gasolina', '00:03:13', 4000000),
(15, 'Positions', '00:02:52', 3000000);

-- Insertar playlists
INSERT INTO playlists (id_usuario, nombre, fecha_creacion) VALUES
(1, 'Mis favoritos', '2024-01-22'),
(2, 'Reguetón 2024', '2024-02-18'),
(3, 'Pop Hits', '2024-03-10'),
(4, 'Rock Clásico', '2024-04-12'),
(5, 'Música para estudiar', '2024-05-05'),
(6, 'Tropical vibes', '2024-06-01'),
(7, 'Flamenco en casa', '2024-07-07'),
(8, 'Canciones alegres', '2024-08-21'),
(9, 'Románticas', '2024-09-01'),
(10, 'Éxitos del momento', '2024-09-20'),
(11, 'Pop Latino', '2024-10-05'),
(12, 'R&B Sensual', '2024-10-16'),
(13, 'Música para relajarse', '2024-10-25'),
(14, 'Dance Party', '2024-11-01'),
(15, 'Hits 2023', '2024-11-15');

-- Insertar playlist_canciones
INSERT INTO playlist_canciones (id_playlist, id_cancion) VALUES
(1, 1), (1, 3), (1, 11),
(2, 3), (2, 6), (2, 14),
(3, 2), (3, 4), (3, 11),
(4, 5), (4, 9), (4, 14),
(5, 7), (5, 10), (5, 15),
(6, 6), (6, 8), (6, 13),
(7, 7), (7, 2), (7, 4),
(8, 1), (8, 11), (8, 5),
(9, 9), (9, 15), (9, 12),
(10, 3), (10, 14), (10, 1),
(11, 13), (11, 12), (11, 7),
(12, 9), (12, 6), (12, 11),
(13, 10), (13, 8), (13, 5),
(14, 14), (14, 2), (14, 4),
(15, 15), (15, 1), (15, 3);

-- Insertar historial
INSERT INTO historial (id_usuario, id_cancion, fecha_reproduccion) VALUES
(1, 1, '2024-09-20 12:30:00'),
(1, 3, '2024-09-20 12:35:00'),
(2, 2, '2024-09-21 09:00:00'),
(2, 6, '2024-09-21 09:10:00'),
(3, 4, '2024-09-22 18:25:00'),
(3, 5, '2024-09-22 18:30:00'),
(4, 7, '2024-09-23 20:15:00'),
(4, 8, '2024-09-23 20:20:00'),
(5, 9, '2024-09-24 13:00:00'),
(5, 10, '2024-09-24 13:05:00'),
(6, 11, '2024-09-25 08:45:00'),
(6, 12, '2024-09-25 08:50:00'),
(7, 13, '2024-09-25 14:00:00'),
(7, 14, '2024-09-25 14:05:00'),
(8, 15, '2024-09-26 17:20:00');

-- Insertar likes
INSERT INTO likes (id_usuario, id_cancion, fecha_like) VALUES
(1, 1, '2024-09-20'),
(1, 3, '2024-09-20'),
(2, 2, '2024-09-21'),
(2, 6, '2024-09-21'),
(3, 4, '2024-09-22'),
(3, 5, '2024-09-22'),
(4, 7, '2024-09-23'),
(4, 8, '2024-09-23'),
(5, 9, '2024-09-24'),
(5, 10, '2024-09-24'),
(6, 11, '2024-09-25'),
(6, 12, '2024-09-25'),
(7, 13, '2024-09-25'),
(7, 14, '2024-09-25'),
(8, 15, '2024-09-26');













-- 1. Listar todas las canciones con el nombre de su álbum y artista
SELECT c.titulo AS cancion, a.titulo AS album, ar.nombre AS artista
FROM canciones c
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista;

-- 2. Mostrar usuarios y el plan al que están suscritos
SELECT u.nombre, p.nombre AS plan, s.estado
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene
SELECT u.nombre, pl.nombre AS playlist, COUNT(pc.id_cancion) AS num_canciones
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.id_playlist;

-- 4. Listar historial de reproducción con nombre de usuario y canción
SELECT h.fecha_reproduccion, u.nombre, c.titulo
FROM historial h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion;

-- 5. Mostrar canciones y si tienen likes, junto con el usuario que dio like
SELECT c.titulo, u.nombre AS usuario_like
FROM canciones c
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
LEFT JOIN usuarios u ON l.id_usuario = u.id_usuario;

-- 6. Usuarios que tienen más de 1 playlist
SELECT u.nombre, COUNT(pl.id_playlist) AS total_playlists
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
GROUP BY u.id_usuario
HAVING COUNT(pl.id_playlist) >1;

-- 7. Canciones con más reproducciones que el promedio global
SELECT titulo, reproducciones
FROM canciones
WHERE reproducciones > (SELECT AVG(reproducciones) FROM canciones);

-- 8. Artistas con al menos un álbum que tenga más de 3 canciones
SELECT DISTINCT ar.nombre
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
GROUP BY a.id_album
HAVING COUNT(c.id_cancion) > 3;

-- 9. Usuarios que dieron like a la canción más popular
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
WHERE l.id_cancion = (
    SELECT id_cancion
    FROM canciones
    ORDER BY reproducciones DESC
    LIMIT 1
);

-- 10. Canciones reproducidas por más de 2 usuarios distintos
SELECT c.titulo, COUNT(DISTINCT h.id_usuario) AS usuarios
FROM canciones c
JOIN historial h ON c.id_cancion = h.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT h.id_usuario) > 2;

-- 11. Top 5 canciones más reproducidas
SELECT titulo, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 5;

-- 12. Cantidad total de likes por artista
SELECT ar.nombre, COUNT(l.id_like) AS total_likes
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
LEFT JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY ar.id_artista;

-- 13. Promedio de duración de canciones por género
SELECT a.genero, SEC_TO_TIME(AVG(TIME_TO_SEC(c.duracion))) AS duracion_promedio
FROM canciones c
JOIN albumes a ON c.id_album = a.id_album
GROUP BY a.genero;

-- 14. Número de usuarios suscritos a cada plan
SELECT p.nombre, COUNT(s.id_usuario) AS total_usuarios
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan;

-- 15. El usuario con más reproducciones en el historial
SELECT u.nombre, COUNT(h.id_historial) AS total_reproducciones
FROM usuarios u
JOIN historial h ON u.id_usuario = h.id_usuario
GROUP BY u.id_usuario
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 16. Las 10 canciones más reproducidas
SELECT titulo, reproducciones
FROM canciones
ORDER BY reproducciones DESC
LIMIT 10;

-- 17. Usuarios que tienen plan activo
SELECT u.nombre, p.nombre AS plan
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
JOIN planes p ON s.id_plan = p.id_plan
WHERE s.estado = 'Activo';

-- 18. Listar las playlists con su cantidad respectiva de canciones
SELECT pl.nombre, COUNT(pc.id_cancion) AS total_canciones
FROM playlists pl
LEFT JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.id_playlist;

-- 19. Listar las canciones reproducidas el último mes
SELECT DISTINCT c.titulo
FROM canciones c
JOIN historial h ON c.id_cancion = h.id_cancion
WHERE h.fecha_reproduccion >= DATE_SUB(NOW(), INTERVAL 1 MONTH);

-- 20. Usuarios que escucharon un mismo artista más de 2 veces
SELECT u.nombre, ar.nombre AS artista, COUNT(*) AS reproducciones
FROM historial h
JOIN usuarios u ON h.id_usuario = u.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista
GROUP BY u.id_usuario, ar.id_artista
HAVING COUNT(*) > 2;

-- 21. Canciones con duración mayor al promedio
SELECT titulo, duracion
FROM canciones
WHERE TIME_TO_SEC(duracion) > (
    SELECT AVG(TIME_TO_SEC(duracion)) FROM canciones
);

-- 22. Álbum con más reproducciones totales
SELECT a.titulo, SUM(c.reproducciones) AS total_reproducciones
FROM albumes a
JOIN canciones c ON a.id_album = c.id_album
GROUP BY a.id_album
ORDER BY total_reproducciones DESC
LIMIT 1;

-- 23. Género musical más popular según reproducciones
SELECT a.genero, SUM(c.reproducciones) AS total
FROM albumes a
JOIN canciones c ON a.id_album = c.id_album
GROUP BY a.genero
ORDER BY total DESC
LIMIT 1;

-- 24. Usuario con más likes dados
SELECT u.nombre, COUNT(l.id_like) AS total_likes
FROM usuarios u
JOIN likes l ON u.id_usuario = l.id_usuario
GROUP BY u.id_usuario
ORDER BY total_likes DESC
LIMIT 1;

-- 25. Canciones que nunca han sido reproducidas
SELECT titulo
FROM canciones
WHERE id_cancion NOT IN (SELECT id_cancion FROM historial);

-- 26. Playlists con canciones de más de 2 géneros diferentes
SELECT pl.nombre, COUNT(DISTINCT a.genero) AS generos
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes a ON c.id_album = a.id_album
GROUP BY pl.id_playlist
HAVING COUNT(DISTINCT a.genero) > 2;

-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos
SELECT u.nombre, COUNT(DISTINCT ar.id_artista) AS artistas
FROM usuarios u
JOIN historial h ON u.id_usuario = h.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
JOIN albumes a ON c.id_album = a.id_album
JOIN artistas ar ON a.id_artista = ar.id_artista
GROUP BY u.id_usuario
HAVING COUNT(DISTINCT ar.id_artista) >= 3;

-- 28. Ranking de artistas por número de oyentes únicos
SELECT ar.nombre, COUNT(DISTINCT h.id_usuario) AS oyentes
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
JOIN historial h ON c.id_cancion = h.id_cancion
GROUP BY ar.id_artista
ORDER BY oyentes DESC;

-- 29. Plan con mayor ingreso generado
SELECT p.nombre, SUM(p.precio) AS ingreso
FROM planes p
JOIN suscripciones s ON p.id_plan = s.id_plan
WHERE s.estado = 'Activo'
GROUP BY p.id_plan
ORDER BY ingreso DESC
LIMIT 1;

-- 30. Canciones agregadas a playlists en los últimos 7 días
SELECT DISTINCT c.titulo
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
JOIN playlists pl ON pc.id_playlist = pl.id_playlist
WHERE pl.fecha_creacion >= DATE_SUB(NOW(), INTERVAL 7 DAY);

-- 31. Listar los 5 artistas con mayor cantidad de canciones
SELECT ar.nombre, COUNT(c.id_cancion) AS total_canciones
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
GROUP BY ar.id_artista
ORDER BY total_canciones DESC
LIMIT 5;

-- 32. Mostrar los álbumes lanzados después del año 2020 junto con su artista
SELECT a.titulo, ar.nombre, a.fecha_lanzamiento
FROM albumes a
JOIN artistas ar ON a.id_artista = ar.id_artista
WHERE YEAR(a.fecha_lanzamiento) > 2020;

-- 33. Obtener los usuarios que nunca han creado una playlist
SELECT nombre
FROM usuarios
WHERE id_usuario NOT IN (SELECT id_usuario FROM playlists);

-- 34. Mostrar las canciones que aparecen en más de 2 playlists distintas
SELECT c.titulo, COUNT(DISTINCT pc.id_playlist) AS num_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT pc.id_playlist) > 2;

-- 35. Listar los artistas que tienen canciones con más de 1000 reproducciones
SELECT DISTINCT ar.nombre
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
WHERE c.reproducciones > 1000;

-- 36. Mostrar el top 3 de usuarios con más canciones reproducidas en total
SELECT u.nombre, COUNT(h.id_historial) AS total
FROM usuarios u
JOIN historial h ON u.id_usuario = h.id_usuario
GROUP BY u.id_usuario
ORDER BY total DESC
LIMIT 3;

-- 37. Playlists que contienen al menos una canción de cada género musical
SELECT pl.nombre
FROM playlists pl
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
JOIN canciones c ON pc.id_cancion = c.id_cancion
JOIN albumes a ON c.id_album = a.id_album
GROUP BY pl.id_playlist
HAVING COUNT(DISTINCT a.genero) = (SELECT COUNT(DISTINCT genero) FROM albumes);

-- 38. Mostrar los usuarios que tienen una suscripción vencida
SELECT u.nombre, s.fecha_fin
FROM usuarios u
JOIN suscripciones s ON u.id_usuario = s.id_usuario
WHERE s.estado = 'Vencido';

-- 39. Listar canciones que recibieron likes de más de 3 usuarios diferentes
SELECT c.titulo, COUNT(DISTINCT l.id_usuario) AS usuarios
FROM canciones c
JOIN likes l ON c.id_cancion = l.id_cancion
GROUP BY c.id_cancion
HAVING COUNT(DISTINCT l.id_usuario) > 3;

-- 40. Mostrar los álbumes con la duración promedio de sus canciones
SELECT a.titulo, SEC_TO_TIME(AVG(TIME_TO_SEC(c.duracion))) AS duracion_promedio
FROM albumes a
JOIN canciones c ON a.id_album = c.id_album
GROUP BY a.id_album;

-- 41. Obtener los artistas que no tienen ningún álbum registrado
SELECT nombre
FROM artistas
WHERE id_artista NOT IN (SELECT id_artista FROM albumes);

-- 42. Listar los usuarios que nunca han dado like a una canción
SELECT nombre
FROM usuarios
WHERE id_usuario NOT IN (SELECT id_usuario FROM likes);

-- 43. Mostrar las canciones más reproducidas por cada usuario (una por usuario)
SELECT u.nombre, c.titulo
FROM usuarios u
JOIN historial h ON u.id_usuario = h.id_usuario
JOIN canciones c ON h.id_cancion = c.id_cancion
WHERE h.id_cancion = (
    SELECT h2.id_cancion
    FROM historial h2
    WHERE h2.id_usuario = u.id_usuario
    GROUP BY h2.id_cancion
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- 44. Listar el top 5 de canciones más agregadas a playlists
SELECT c.titulo, COUNT(pc.id_playlist) AS total_playlists
FROM canciones c
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
GROUP BY c.id_cancion
ORDER BY total_playlists DESC
LIMIT 5;

-- 45. Mostrar el plan con menor número de usuarios suscritos
SELECT p.nombre, COUNT(s.id_usuario) AS total
FROM planes p
LEFT JOIN suscripciones s ON p.id_plan = s.id_plan
GROUP BY p.id_plan
ORDER BY total ASC
LIMIT 1;

-- 46. Listar las canciones reproducidas por usuarios de México
SELECT DISTINCT c.titulo
FROM canciones c
JOIN historial h ON c.id_cancion = h.id_cancion
JOIN usuarios u ON h.id_usuario = u.id_usuario
WHERE u.pais = 'México';

-- 47. Mostrar los artistas cuyo género principal coincide con el género más popular
SELECT ar.nombre
FROM artistas ar
WHERE ar.genero_principal = (
    SELECT a.genero
    FROM albumes a
    JOIN canciones c ON a.id_album = c.id_album
    GROUP BY a.genero
    ORDER BY SUM(c.reproducciones) DESC
    LIMIT 1
);

-- 48. Listar los usuarios que tienen al menos una playlist con más de 5 canciones
SELECT DISTINCT u.nombre
FROM usuarios u
JOIN playlists pl ON u.id_usuario = pl.id_usuario
JOIN playlist_canciones pc ON pl.id_playlist = pc.id_playlist
GROUP BY pl.id_playlist
HAVING COUNT(pc.id_cancion) > 5;

-- 49. Mostrar los usuarios que comparten canciones en común en sus playlists
SELECT DISTINCT u1.nombre AS usuario1, u2.nombre AS usuario2
FROM playlist_canciones pc1
JOIN playlist_canciones pc2 ON pc1.id_cancion = pc2.id_cancion AND pc1.id_playlist <> pc2.id_playlist
JOIN playlists p1 ON pc1.id_playlist = p1.id_playlist
JOIN playlists p2 ON pc2.id_playlist = p2.id_playlist
JOIN usuarios u1 ON p1.id_usuario = u1.id_usuario
JOIN usuarios u2 ON p2.id_usuario = u2.id_usuario
WHERE u1.id_usuario < u2.id_usuario;

-- 50. Listar los artistas que tienen canciones en playlists de más de 5 usuarios diferentes
SELECT ar.nombre, COUNT(DISTINCT pl.id_usuario) AS usuarios
FROM artistas ar
JOIN albumes a ON ar.id_artista = a.id_artista
JOIN canciones c ON a.id_album = c.id_album
JOIN playlist_canciones pc ON c.id_cancion = pc.id_cancion
JOIN playlists pl ON pc.id_playlist = pl.id_playlist
GROUP BY ar.id_artista
HAVING COUNT(DISTINCT pl.id_usuario) > 5;



