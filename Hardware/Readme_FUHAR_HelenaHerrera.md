# OceanSafe Canary Solutions - Infraestructura de Hardware (Módulo 0371)

Este documento detalla el análisis y diseño de la infraestructura física de OceanSafe, basado en la topología de red intermodular que integra oficinas en dos plantas y servicios críticos de monitorización en el Puerto de la Cruz, Tenerife.

---

## 1. Análisis de Necesidades de Hardware

Según el diseño de red implementado en Cisco Packet Tracer, la infraestructura física se compone de los siguientes nodos:

### Equipamiento por Planta y Departamento
| Ubicación | VLAN | Dispositivos Físicos | Cantidad | Perfil de Hardware |
| :--- | :--- | :--- | :---: | :--- |
| **Planta 0** | 10 | PCs de Administración | 2 | Estándar / Ofimática |
| **Planta 0** | 20 | Laptop de Dirección | 1 | Movilidad / Seguridad |
| **Planta 0** | 60 | Servidores (Server0, Server1) | 2 | Alto Rendimiento / RAID 1 |
| **Planta 0** | 70/80/99 | Laptops y Smartphones | 4 | Gestión y WiFi invitados |
| **Planta 1** | 30 | PCs de Desarrollo | 2 | Estación de trabajo (Workstation) |
| **Planta 1** | 40 | PCs y Laptop de Soporte | 3 | Diagnóstico y monitorización |
| **Planta 1** | 50 | PCs de Formación (Aula) | 4 | Robustos / Duraderos |

**Total de equipos finales:** 18 dispositivos gestionados.

---

## 2. Componentes de un Equipo Informático: El Servidor (VLAN 60)

Para los servidores centrales de la **VLAN 60**, se han priorizado componentes de grado industrial:

* **CPU (Microprocesador):** Arquitectura multinúcleo para gestionar flujos de datos concurrentes de los sensores marinos.
* **Memoria RAM (ECC):** Vital para corregir errores de bits y garantizar la integridad de los datos medioambientales.
* **Placa Base:** Con doble interfaz de red (NIC) para permitir redundancia física y segmentación de tráfico.
* **Fuente de Alimentación (PSU):** Certificación 80 Plus Platinum para maximizar la eficiencia energética.

---

## 3. Configuración de Hardware Propuesta

### Equipo Representativo: Workstation de Desarrollo (VLAN 30)
Configuración real seleccionada para los puestos **PC04 y PC05**:

* **Procesador (CPU):** Intel Core i7-13700K (16 núcleos).
* **Memoria RAM:** 64GB DDR5 5200MHz (Kit 2x32GB).
* **Placa Base:** ASUS ProArt Z790-CREATOR WIFI (Doble LAN 10G/2.5G).
* **Almacenamiento:** 1TB SSD Samsung 990 Pro NVMe PCIe 4.0.
* **Refrigeración:** Noctua NH-D15 (Refrigeración por aire de alta fiabilidad).
* **Chasis:** Fractal Meshify 2 Compact (Filtros de alta densidad contra el salitre).

---

## 4. Sistema de Almacenamiento y Seguridad

* **Tecnología:** Almacenamiento híbrido con SSDs para S.O. y HDDs empresariales para el histórico de datos.
* **RAID 1 (Mirroring):** Implementado en servidores para garantizar la disponibilidad 24/7. Ante un fallo mecánico de un disco, el sistema continúa operativo, permitiendo el reemplazo en caliente (*hot-swap*).

---

## 5. Adaptación al Entorno y Fiscalidad

* **Resiliencia Climática:** Toda la configuración ha sido seleccionada con sistemas de filtrado de aire y disipación pasiva/aire para mitigar el impacto de la humedad y la salinidad del Puerto de la Cruz.
* **Presupuesto Regional:** Los cálculos económicos incluyen el **IGIC (7%)** correspondiente a la normativa fiscal de Canarias.

---

## Entregables en GitHub
- `README.md`: Resumen de la infraestructura física.
- `OceanSafe_analisis_hardware.pdf`: Documentación detallada de componentes.
   * **Componentes Reales**: He seleccionado modelos específicos como el procesador Intel i7-13700K y la placa base ASUS ProArt Z790, elegida por su doble puerto de red (10GbE + 2.5GbE), ideal para tu segmentación de VLANs.

   * **Justificación Profesional**: Se detalla por qué se han elegido componentes con filtros antipolvo y refrigeración por aire de alta fiabilidad (Noctua) debido a la salinidad y humedad ambiental del entorno costero.

   * **Almacenamiento**: Explicación técnica del uso de RAID 1 en la VLAN 60 para garantizar que los datos de vertidos nunca se pierdan por un fallo físico.
- `OceanSafe_Presupuesto.xlsx`: Coste de los equipos de cada VLAN.
   * **Desglose por VLAN**: Una hoja con el inventario completo (18 equipos) y precios de mercado actuales.

   * **Detalle de Configuración**: Una segunda pestaña con el coste pieza por pieza de la Workstation representativa de la VLAN 30.

   ##  Autor
* **Helena Herrera Hervás** - Estudiante de 1º de ASIR.
* Proyecto Intermodular - Prometeo *25/26.