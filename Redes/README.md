# Proyecto de Planificación y Administración de Redes (0370)

Este repositorio contiene el diseño, implementación y documentación de la infraestructura de red para una empresa distribuida en dos plantas. La solución se ha desarrollado utilizando **Cisco Packet Tracer** y se centra en la seguridad, segmentación y escalabilidad.

## Requisitos del Proyecto
- Segmentación por **VLANs** para diferentes departamentos.
- Enrutamiento **Inter-VLAN** (Router-on-a-stick).
- Configuración de servicios **DHCP y DNS**.
- Implementación de políticas de seguridad mediante **ACLs**.
- Infraestructura inalámbrica (**Wi-Fi**) segmentada para empleados e invitados.

## Topología de Red
La red sigue un diseño jerárquico con los siguientes niveles:
- **Capa de Núcleo/Distribución:** Router Cisco ISR4331 y Switch Multilayer 3650.
- **Capa de Acceso:** Switches gestionables 2960 distribuidos por planta.
- **CPD (Centro de Procesamiento de Datos):** Servidores con direccionamiento estático.

### Distribución por Plantas:
- **Planta Baja:** Recepción, Administración, Dirección y Sala de Servidores.
- **Primera Planta:** Desarrollo, Soporte Técnico y Aula de Formación.

## Tabla de Direccionamiento IP

| VLAN | Nombre | Red IP | Gateway | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| 10 | ADMIN | 192.168.10.0/24 | 192.168.10.1 | Administración |
| 20 | DIR | 192.168.20.0/24 | 192.168.20.1 | Dirección |
| 30 | DEV | 192.168.30.0/24 | 192.168.30.1 | Desarrollo |
| 40 | SOPORTE | 192.168.40.0/24 | 192.168.40.1 | Soporte Técnico |
| 50 | FORMACION | 192.168.50.0/24 | 192.168.50.1 | Aula de Formación |
| 60 | SRV | 192.168.60.0/24 | 192.168.60.1 | Servidores (CPD) |
| 70 | EMPLEADOS| 192.168.70.0/24 | 192.168.70.1 | WiFi Corporativo |
| 80 | INVITADOS| 192.168.80.0/24 | 192.168.80.1 | WiFi Invitados (Aislada) |
| 99 | MGMT | 192.168.99.0/24 | 192.168.99.1 | Gestión de Dispositivos |

## Políticas de Seguridad (ACLs)
Se han implementado Listas de Control de Acceso (ACLs) para cumplir con las siguientes directivas:
1. **Restricción Aula:** La VLAN Formación (50) tiene denegado el acceso a la VLAN Dirección (20).
2. **Protección Admin:** La VLAN Desarrollo (30) no puede acceder a la VLAN Administración (10).
3. **Acceso a Servidores:** Administración (10) tiene acceso permitido al CPD (60).
4. **Gestión Segura:** Solo los dispositivos en la VLAN MGMT (99) pueden administrar el router y los switches mediante acceso remoto (VTY).

## Configuración y Servicios
- **Inter-VLAN Routing:** Configurado mediante subinterfaces en el Router (802.1Q).
- **DHCP:** El Router actúa como servidor DHCP para todas las VLANs de usuarios, excluyendo las IPs de gestión y gateways.
- **DNS:** Servidor dedicado en la IP `192.168.60.10` para resolución de nombres interna.
- **Wi-Fi:** - `SSID_EMPRESA`: Mapeado a la VLAN de empleados.
    - `SSID_INVITADOS`: Mapeado a la VLAN 80, con acceso restringido solo a salida externa.

## Contenido de la Carpeta
- `/intermodular_HelenaHerrera.pkt`: Archivo de simulación para Cisco Packet Tracer.
- `/documentacion_redes_HelenaHerrera.pdf`: Documento detallado con esquemas, tablas de direccionamiento, capturas de configuración y pruebas de conectividad.

---
*Proyecto realizado para el módulo de Planificación y Administración de Redes.*
##  Autor
* **Helena Herrera Hervás** - Estudiante de 1º de ASIR.
* Proyecto Intermodular - Prometeo *25/26.