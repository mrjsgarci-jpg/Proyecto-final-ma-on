-- Script de inicialización de base de datos MySQL
-- Ejecutar: mysql -u root -p < scripts/init_db.sql

CREATE DATABASE IF NOT EXISTS turismo_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE turismo_db;

CREATE TABLE IF NOT EXISTS ofertas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT NOT NULL,
    descripcion_corta VARCHAR(500) NOT NULL,
    imagen_url VARCHAR(500) NOT NULL,
    precio INT NOT NULL,
    duracion VARCHAR(100) NOT NULL,
    destino VARCHAR(150) NOT NULL,
    itinerario TEXT NOT NULL,
    detalles TEXT NOT NULL,
    activa INT DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS reservas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    oferta_id INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(200) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    num_personas INT NOT NULL,
    fecha_viaje VARCHAR(20) NOT NULL,
    metodo_pago VARCHAR(50) NOT NULL,
    notas TEXT DEFAULT '',
    estado VARCHAR(30) DEFAULT 'pendiente',
    creado_en DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (oferta_id) REFERENCES ofertas(id)
) ENGINE=InnoDB;

-- Datos de ejemplo (opcional, la API también los inserta automáticamente)
INSERT INTO ofertas (titulo, descripcion, descripcion_corta, imagen_url, precio, duracion, destino, itinerario, detalles)
SELECT * FROM (SELECT
    'Ruta dos Faros de Mañón' AS titulo,
    'Descubre la costa norte de Galicia en una ruta guiada por los dos faros emblemáticos de Mañón.' AS descripcion,
    'Recorre los impresionantes faros de Punta Maó y Estaca de Bares.' AS descripcion_corta,
    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800' AS imagen_url,
    45 AS precio,
    '4 horas' AS duracion,
    'Mañón, A Coruña' AS destino,
    '09:00 Punto de encuentro\n14:00 Faro de Estaca de Bares\n16:00 Regreso' AS itinerario,
    'Incluye guía local y seguro.' AS detalles
) AS tmp
WHERE NOT EXISTS (SELECT 1 FROM ofertas LIMIT 1);
