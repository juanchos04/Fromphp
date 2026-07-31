-- crea base y tablas (usa el SQL que ya tienes)
CREATE DATABASE IF NOT EXISTS perfumes;
USE perfumes;

CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio INT,
    imagen VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cliente VARCHAR(100),
    producto VARCHAR(100),
    precio INT,
    estado VARCHAR(50)
);

-- Inserta ejemplos (puedes mantener producto.sql separado si prefieres)
INSERT INTO productos (nombre, precio, imagen) VALUES
('Perfume Hombre Elite', 120000, 'img/perfume1.jpg'),
('Perfume Mujer Luxury', 110000, 'img/perfume1.jpg');
