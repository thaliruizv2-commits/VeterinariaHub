-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-11-2025 a las 00:02:33
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `veterinaria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascotas`
--

CREATE TABLE `mascotas` (
  `id_mascota` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `especie` varchar(50) NOT NULL,
  `raza` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `id_propietario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mascotas`
--

INSERT INTO `mascotas` (`id_mascota`, `nombre`, `especie`, `raza`, `fecha_nacimiento`, `id_propietario`) VALUES
(1, 'Max', 'Perro', 'Labrador', '2019-06-12', 1),
(2, 'Luna', 'Gato', 'Siamés', '2020-09-01', 2),
(3, 'Rocky', 'Perro', 'Bulldog', '2018-03-22', 3),
(4, 'Milo', 'Gato', 'Mestizo', '2021-11-15', 4),
(5, 'Bella', 'Perro', 'Golden Retriever', '2017-01-20', 5),
(6, 'Nala', 'Gato', 'Persa', '2019-04-10', 6),
(7, 'Thor', 'Perro', 'Pastor Alemán', '2016-08-05', 7),
(8, 'Kira', 'Gato', 'Bengalí', '2022-02-28', 8),
(9, 'Oso', 'Perro', 'Pug', '2020-12-11', 9),
(10, 'Coco', 'Ave', 'Periquito', '2021-05-06', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `propietarios`
--

CREATE TABLE `propietarios` (
  `id_propietario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `propietarios`
--

INSERT INTO `propietarios` (`id_propietario`, `nombre`, `telefono`, `email`) VALUES
(1, 'María Gómez', '3115550123', 'maria.gomez@example.com'),
(2, 'Juan Pérez', '3104442233', 'juan.perez@example.com'),
(3, 'Ana Fernández', '3127778899', 'ana.fernandez@example.com'),
(4, 'Carlos Ramírez', '3159993344', 'carlos.ramirez@example.com'),
(5, 'Lucía Torres', '3201112233', 'lucia.torres@example.com'),
(6, 'Pedro Morales', '3172223344', 'pedro.morales@example.com'),
(7, 'Sofía Castillo', '3133334455', 'sofia.castillo@example.com'),
(8, 'Diego Rivera', '3144445566', 'diego.rivera@example.com'),
(9, 'Valentina Ruiz', '3165556677', 'valentina.ruiz@example.com'),
(10, 'Andrés Lozano', '3196667788', 'andres.lozano@example.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `veterinarios`
--

CREATE TABLE `veterinarios` (
  `id_veterinario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `especialidad` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `veterinarios`
--

INSERT INTO `veterinarios` (`id_veterinario`, `nombre`, `especialidad`, `telefono`, `email`) VALUES
(1, 'Dra. Isabel Méndez', 'Medicina interna', '3112223344', 'isabel.mendez@vet.com'),
(2, 'Dr. Andrés Salas', 'Cirugía', '3105556677', 'andres.salas@vet.com'),
(3, 'Dra. Paula Jiménez', 'Dermatología', '3124445566', 'paula.jimenez@vet.com'),
(4, 'Dr. Ricardo Molina', 'Odontología', '3151112233', 'ricardo.molina@vet.com'),
(5, 'Dra. Elena Vargas', 'Cardiología', '3167778899', 'elena.vargas@vet.com'),
(6, 'Dr. Mateo Díaz', 'Radiología', '3145556677', 'mateo.diaz@vet.com'),
(7, 'Dra. Carolina Ríos', 'Neonatología', '3173334455', 'carolina.rios@vet.com'),
(8, 'Dr. Sergio López', 'Traumatología', '3184445566', 'sergio.lopez@vet.com'),
(9, 'Dra. Natalia Bravo', 'Oftalmología', '3195556677', 'natalia.bravo@vet.com'),
(10, 'Dr. Fernando Castro', 'Medicina general', '3206667788', 'fernando.castro@vet.com');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  ADD PRIMARY KEY (`id_mascota`),
  ADD KEY `idx_mascotas_propietario` (`id_propietario`);

--
-- Indices de la tabla `propietarios`
--
ALTER TABLE `propietarios`
  ADD PRIMARY KEY (`id_propietario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_propietarios_email` (`email`);

--
-- Indices de la tabla `veterinarios`
--
ALTER TABLE `veterinarios`
  ADD PRIMARY KEY (`id_veterinario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  MODIFY `id_mascota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `propietarios`
--
ALTER TABLE `propietarios`
  MODIFY `id_propietario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `veterinarios`
--
ALTER TABLE `veterinarios`
  MODIFY `id_veterinario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `mascotas`
--
ALTER TABLE `mascotas`
  ADD CONSTRAINT `mascotas_ibfk_1` FOREIGN KEY (`id_propietario`) REFERENCES `propietarios` (`id_propietario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
