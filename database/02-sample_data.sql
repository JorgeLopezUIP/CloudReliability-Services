-- =====================================================
-- CloudReliability Services
-- Empresa IT - Datos de demostracion
-- Todos los registros son ficticios.
-- =====================================================

USE empresa_it;

-- Departamentos
INSERT INTO departamentos (id, nombre) VALUES
(1, 'Administracion'),
(2, 'Desarrollo'),
(3, 'Infraestructura'),
(4, 'Soporte Tecnico'),
(5, 'Seguridad Informatica');

-- Empleados
INSERT INTO empleados
(id, nombre, correo, departamento_id, fecha_ingreso)
VALUES
(1, 'Carlos Mendoza', 'carlos.mendoza@example.com', 1, '2022-03-15'),
(2, 'Maria Torres', 'maria.torres@example.com', 2, '2021-08-10'),
(3, 'Jose Ramirez', 'jose.ramirez@example.com', 3, '2020-11-20'),
(4, 'Ana Castillo', 'ana.castillo@example.com', 4, '2023-01-09'),
(5, 'Luis Herrera', 'luis.herrera@example.com', 5, '2022-06-18'),
(6, 'Sofia Morales', 'sofia.morales@example.com', 2, '2023-04-12'),
(7, 'Daniel Ortega', 'daniel.ortega@example.com', 4, '2021-09-25'),
(8, 'Laura Perez', 'laura.perez@example.com', 3, '2020-02-17');

-- Equipos
INSERT INTO equipos
(id, nombre, tipo, sistema_operativo, estado, empleado_id, fecha_adquisicion)
VALUES
(1, 'SRV-PROD-01', 'Servidor', 'Ubuntu Server 24.04', 'Activo', 3, '2023-01-15'),
(2, 'SRV-DB-01', 'Servidor', 'Ubuntu Server 24.04', 'Activo', 8, '2023-02-20'),
(3, 'PC-ADM-01', 'Desktop', 'Windows 11', 'Activo', 1, '2023-05-10'),
(4, 'LAP-DEV-01', 'Laptop', 'Windows 11', 'Activo', 2, '2023-06-12'),
(5, 'LAP-DEV-02', 'Laptop', 'Ubuntu 24.04', 'Activo', 6, '2023-07-18'),
(6, 'PC-SOP-01', 'Desktop', 'Windows 10', 'Mantenimiento', 4, '2022-04-25'),
(7, 'SRV-BACKUP-01', 'Servidor', 'Debian 12', 'Activo', 8, '2023-08-01'),
(8, 'LAP-SEC-01', 'Laptop', 'Kali Linux', 'Activo', 5, '2023-09-14'),
(9, 'PC-SOP-02', 'Desktop', 'Windows 11', 'Activo', 7, '2023-10-05'),
(10, 'SRV-TEST-01', 'Servidor', 'Ubuntu Server 22.04', 'Activo', 3, '2022-12-01');

-- Incidencias
INSERT INTO incidencias
(id, titulo, descripcion, prioridad, estado, fecha_reporte, empleado_id, equipo_id)
VALUES
(1, 'Servidor de produccion sin respuesta', 'El servidor presenta problemas de disponibilidad.', 'Critica', 'Abierta', '2026-11-01 08:30:00', 3, 1),
(2, 'Error en servicio de base de datos', 'El servicio de base de datos no responde correctamente.', 'Critica', 'En progreso', '2026-11-02 09:15:00', 8, 2),
(3, 'Problema de inicio de sesion', 'El usuario no puede iniciar sesion en su equipo.', 'Alta', 'Abierta', '2026-11-03 10:20:00', 1, 3),
(4, 'Fallo en entorno de desarrollo', 'El entorno de desarrollo presenta errores.', 'Alta', 'En progreso', '2026-11-04 11:00:00', 2, 4),
(5, 'Problemas de conectividad', 'El equipo presenta desconexiones de red.', 'Alta', 'Abierta', '2026-11-05 13:40:00', 6, 5),
(6, 'Equipo lento', 'El rendimiento del equipo ha disminuido.', 'Alta', 'Resuelta', '2026-11-06 14:10:00', 4, 6),
(7, 'Error en copias de seguridad', 'No se completa correctamente el proceso de respaldo.', 'Media', 'Abierta', '2026-11-07 08:45:00', 8, 7),
(8, 'Actualizacion de software', 'Se requiere actualizar las herramientas de trabajo.', 'Media', 'En progreso', '2026-11-08 09:30:00', 5, 8),
(9, 'Problema con perifericos', 'El equipo no reconoce un dispositivo conectado.', 'Media', 'Resuelta', '2026-11-09 10:15:00', 7, 9),
(10, 'Revision de servidor de pruebas', 'Se solicita revisar el estado del servidor.', 'Baja', 'Resuelta', '2026-11-10 12:00:00', 3, 10);

-- Mantenimientos
INSERT INTO mantenimientos
(id, equipo_id, descripcion, fecha_mantenimiento, costo)
VALUES
(1, 1, 'Mantenimiento preventivo del servidor', '2026-10-01', 85.00),
(2, 2, 'Revision del sistema de base de datos', '2026-10-05', 120.00),
(3, 3, 'Limpieza y optimizacion del equipo', '2026-10-10', 45.00),
(4, 4, 'Mantenimiento de hardware', '2026-10-15', 150.00),
(5, 6, 'Revision y reparacion del equipo', '2026-10-20', 60.00),
(6, 7, 'Mantenimiento del servidor de respaldo', '2026-10-25', 95.00);