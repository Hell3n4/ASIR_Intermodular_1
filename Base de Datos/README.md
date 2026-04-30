#  OceanSafe Canary Solutions - Base de Datos

Este repositorio contiene el diseño, implementación y administración de la base de datos central de **OceanSafe**, una empresa tecnológica ubicada en el **Puerto de la Cruz** dedicada a la monitorización ambiental marina y ciberseguridad industrial.

## Diseño del Sistema

### 1. Información Almacenada
El sistema gestiona la trazabilidad completa de la red de sensores:
1. Zonas (Ubicaciones): Playa Jardín, Muelle, etc. Es necesaria para saber dónde están los dispositivos físicamente.
2. Dispositivos/Sensores: Almacena el ID, tipo y estado (coincidiendo con tu XML). Es vital para el inventario y la monitorización en tiempo real.
3. Personal Técnico: Datos de los empleados. Es necesario para asignar responsabilidades de mantenimiento (vinculación ID/IDREF del XML).
4. Alertas/Logs: Historial de cuándo un sensor pasa a estado "alerta". Es fundamental para la auditoría de ciberseguridad.
5. Departamentos (Redes): Relacionado con tu diseño de Packet Tracer (Administración, Soporte, Desarrollo) para saber qué equipo humano gestiona qué segmento de red.

---
### Diagrama Entidad-Relación (E-R)
El modelo refleja la infraestructura del Puerto de la Cruz y la estructura jerárquica de la empresa.

### Modelo Relacional
Departamentos (id_depto, nombre_depto, planta)

Tecnicos (id_tecnico, nombre, email, id_depto)

Zonas (id_zona, nombre_zona, ubicacion_gps)

Dispositivos (id_dispositivo, tipo, estado, id_zona, id_tecnico_responsable)

Alertas (id_alerta, id_dispositivo, fecha_hora, descripcion)


---

## Implementación SQL

El proyecto se divide en dos scripts principales para facilitar la administración:

1.  **`creacion.sql`**: Define la estructura de tablas, tipos de datos (VARCHAR, ENUM, INT) y las restricciones de integridad (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK`).
3.  **`consultas.sql`**: Consultas operativas (JOINs, filtros y búsquedas) para la gestión diaria.

---

## Administración y Mantenimiento

### Gestión de Usuarios
Para cumplir con los principios de seguridad de ASIR, se ha definido un usuario con privilegios limitados para la aplicación:

##  Autor
* **Helena Herrera Hervás** - Estudiante de 1º de ASIR.
* Proyecto Intermodular - Prometeo *25/26.