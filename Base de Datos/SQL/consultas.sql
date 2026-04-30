/*1. El "Contador de Responsabilidades" 
Objetivo: El jefe de operaciones quiere saber qué técnicos están más saturados de trabajo.
Muestra el nombre del técnico y el número total de dispositivos que tiene asignados.*/

SELECT e.nombre, e.apellidos, COUNT(d.id_dispositivo) as num_dispositivos
FROM Dispositivos d
INNER JOIN Tecnicos t ON d.id_tecnico = t.id_tecnico
INNER JOIN Empleados e ON t.id_empleado = e.id_empleado
GROUP BY  e.nombre, e.apellidos, d.id_tecnico
ORDER BY num_dispositivos DESC;



/*2. Informe de Gastos por Departamento (Finanzas)
Objetivo: La dirección quiere identificar qué departamentos están gastando más de 5.000€ al mes solo en salarios base, para evaluar recortes de presupuesto.
Muestra el nombre del departamento y la suma de sus salarios base.
La condición: Solo deben aparecer los departamentos cuya suma total de salarios sea mayor a 5000.
*/

SELECT d.nombre_dpto, SUM(c.salario_base) AS Gasto_Total_Salarial
FROM Departamentos d
INNER JOIN Empleados e ON d.id_dpto = e.id_dpto
INNER JOIN Contratos c ON e.id_empleado = c.id_empleado
GROUP BY d.nombre_dpto
HAVING SUM(c.salario_base) > 5000;


/*3. Filtro de Seguridad Avanzado
Objetivo: Identificar qué zonas tienen problemas ahora mismo sin listar todos los dispositivos.
Saca un listado de los nombres de las Zonas que tienen actualmente algún dispositivo en estado 'alerta'. No deben aparecer las zonas que están "limpias".*/

SELECT z.nombre_zona, a.*, d.id_tecnico
FROM Zonas z
INNER JOIN Dispositivos d ON z.id_zona = d.id_zona
INNER JOIN Alertas a ON d.id_dispositivo = a.id_dispositivo
WHERE d.estado ='alerta';


/*4. Auditoría de Seguridad por Patrón de Red 
Objetivo: Se sospecha que ha habido un intento de hackeo desde una red específica. Los administradores creen que el atacante usó una IP que empieza por 192.168.10. (VLAN de Admin) o una que termina en .5.
Muestra la fecha, el ID del técnico y la IP de todos los logs de acceso.
La condición: El acceso debe haber sido fallido (exitoso = 0) Y la IP debe cumplir uno de los dos patrones mencionados.*/


SELECT fecha_conexion, id_tecnico, ip_origen
FROM Logs_Acceso
WHERE exitoso = FALSE AND (ip_origen LIKE '192.168.10.%' OR ip_origen LIKE '%.5');



/*5. Técnicos "Todoterreno" en Zonas Específicas (JOIN + WHERE + GROUP BY)
Objetivo: Queremos premiar a los técnicos que gestionan muchos dispositivos en zonas que contienen la palabra "Playa" en su nombre (como Playa Jardín).
Muestra el nombre del técnico y cuántos dispositivos tiene a su cargo.
La condición: Solo cuenta los dispositivos que estén en zonas que tengan la palabra "Playa" en su nombre. Además, solo muestra a los técnicos que tengan más de 1 dispositivo en esas condiciones.*/

SELECT CONCAT(e.nombre, ' ' e.apellidos) AS Nombre_del_tecnico, COUNT(d.id_dispositivo) AS Total_Dispositivos
From Empleados e
INNER JOIN Tecnicos t ON e.id_empleado = t.id_empleado
INNER JOIN Dispositivos d ON t.id_tecnico = d.id_tecnico
INNER JOIN Zonas z ON d.id_zona = z.id_zona

WHERE z.nombre_zona LIKE '%Playa%' 
GROUP BY e.id_empleado, e.nombre, e.apellidos 
HAVING COUNT(d.id_dispositivo)>1
ORDER BY Total_Dispositivos DESC;
