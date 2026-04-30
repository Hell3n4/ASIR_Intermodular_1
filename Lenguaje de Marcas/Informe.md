# Proyecto Intermodular: OceanSafe Canary Solutions
La Idea: "OceanSafe Canary Solutions"
OceanSafe es una consultora tecnológica especializada en monitorización ambiental marina y ciberseguridad industrial. La empresa se dedica a desplegar boyas inteligentes y sensores en la costa del Puerto de la Cruz para medir la calidad del agua, temperatura y vertidos, protegiendo esos datos críticos contra ataques cibernéticos para que las instituciones públicas puedan tomar decisiones basadas en datos íntegros.

## Módulo: Lenguajes de Marcas y Sistemas de Gestión de Información (0373) 

### 1. Descripción de los datos
El archivo `datos.xml` representa el inventario de sensores de monitorización ambiental y ciberseguridad desplegados en el **Puerto de la Cruz**. Incluye:
- **Zonas:** Ubicaciones reales (Playa Jardín, Muelle).
- **Dispositivos:** Sensores con ID único, tipo y estado.
- **Personal:** Técnicos responsables vinculados mediante ID/IDREF.

### 2. Validación
El sistema se valida mediante `modelo.dtd`, que asegura:
- Que los estados sean solo: `activo`, `mantenimiento` o `alerta`.
- Que cada sensor tenga un responsable existente.
- La jerarquía correcta de los elementos.

### 3. Transformación y Visualización
Se utiliza `transform.xsl` junto con **Bootstrap 5** para generar un reporte visual:
- **Colores automáticos:** Los sensores en "alerta" se muestran en rojo.
- **Navegación:** Enlaces internos para saltar entre zonas del Puerto.
- **Diseño:** Totalmente responsive para tablets y móviles.

### 4. Integración
Este XML/JSON actúa como la base de datos de configuración de la red. Los datos de sensores aquí definidos son los que viajan a través de la infraestructura diseñada en el módulo de **Redes**.

##  Autor
* **Helena Herrera Hervás** - Estudiante de 1º de ASIR.
* Proyecto Intermodular - Prometeo *25/26.