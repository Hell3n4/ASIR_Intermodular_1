# OceanSafe - Infraestructura en la Nube (AWS)

Este documento describe el análisis y diseño de la arquitectura Cloud para la plataforma OceanSafe, enfocada en la centralización de datos marinos y la escalabilidad de la ciberseguridad industrial.

## 1. Elección de Proveedor Cloud: Amazon Web Services (AWS)
Se ha seleccionado **AWS** como proveedor principal debido a su liderazgo en el sector y su robusta oferta de servicios específicos para el Internet de las Cosas (IoT).

* **Por qué AWS:** Por su capacidad de pago por uso, su alta disponibilidad en infraestructuras críticas y la facilidad para integrar herramientas de seguridad avanzadas.
* **Ventajas para OceanSafe:** Permite gestionar de forma segura los certificados digitales de las boyas y escalar la base de datos automáticamente si el número de sensores en las costas canarias aumenta.

## 2. Arquitectura Cloud Propuesta
La arquitectura se basa en un modelo de procesamiento de eventos para minimizar costes y maximizar la seguridad:

**Diagrama de flujo lógico:**
`Sensores (Boyas) ➔ AWS Lambda (Procesado) ➔ Amazon RDS (Base de Datos) ➔ EC2 (Panel Web)`



* **Acceso de Usuarios:** Los técnicos y autoridades accederán a través de una dirección IP elástica asociada a la instancia EC2 que aloja el Dashboard.

## 3. Servicios Cloud Utilizados
| Servicio | Función en el Proyecto |
| :--- | :--- |
| **Amazon EC2** | Servidor virtual (instancia Linux) donde se ejecuta la aplicación web de gestión. |
| **Amazon RDS** | Base de datos relacional gestionada (PostgreSQL) para el histórico de telemetría. |
| **Amazon S3** | Almacenamiento de bajo coste para logs de ciberseguridad y backups. |

## 4. Estimación de Costes Mensuales
A continuación, se detalla una estimación aproximada para mantener la infraestructura operativa para el Puerto de la Cruz (aprox. 10 nodos de sensores):

| Servicio Cloud | Recurso Estimado | Coste Mensual Aprox. |
| :--- | :--- | :---: |
| **Amazon EC2** | Instancia t3.micro (750h/mes) | 8.50 € |
| **Amazon RDS** | Instancia db.t3.micro (20GB SSD) | 15.00 € |
| **Amazon S3** | 50 GB Almacenamiento Estándar | 1.20 € |
| **TOTAL ESTIMADO** | | **24.70 € / mes** |

> **Nota sobre el Nivel Gratuito (Free Tier):** AWS ofrece una capa gratuita durante los primeros 12 meses. Para el volumen actual del proyecto OceanSafe, el coste durante el primer año podría ser de **0.00 €**, ya que todos los servicios seleccionados están incluidos en dicha promoción.
>
> *Nota: Los precios no incluyen IGIC (7%).*

##  Autor
* **Helena Herrera Hervás** - Estudiante de 1º de ASIR.
* Proyecto Intermodular - Prometeo *25/26.