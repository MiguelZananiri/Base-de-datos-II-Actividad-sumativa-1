-- [CASO 1]
SELECT 
TO_CHAR (numrut_cli, '99G999G999' ) || '-' || dvrut_cli AS "RUT Cliente",
nombre_cli || ' ' || appaterno_cli || ' ' || apmaterno_cli AS "Nombre Completo Cliente",
direccion_cli AS "Direccion Cliente",
TO_CHAR(renta_cli, '$9G999G999') AS "Renta Cliente",
'0' || SUBSTR(celular_cli, 1, 1) || '-' || SUBSTR(celular_cli, 2, 3) || '-' || SUBSTR(celular_cli, 5, 8) AS "Celular Cliente",
CASE
    WHEN renta_cli > 500000 THEN 'TRAMO 1'
    WHEN renta_cli BETWEEN 400000 AND 500000 THEN 'TRAMO 2'
    WHEN renta_cli BETWEEN 200000 AND 399999 THEN 'TRAMO 3'
    WHEN renta_cli < 200000 THEN 'TRAMO 4'
END AS "Trama Renta Cliente"
FROM CLIENTE
WHERE renta_cli BETWEEN &renta_min AND &renta_max AND celular_cli IS NOT NULL
ORDER BY "Nombre Completo Cliente" ASC;

-- [CASO 2]
SELECT id_categoria_emp AS "CODIGO_CATEGORIA",
CASE
    WHEN id_categoria_emp = 1 THEN 'Gerente'
    WHEN id_categoria_emp = 2 THEN 'Supervisor'
    WHEN id_categoria_emp = 3 THEN 'Ejecutivo de Arriendo'
    WHEN id_categoria_emp = 4 THEN 'Auxiliar'
END AS "DESCRIPCION_CATEGORIA",
COUNT(*) AS "CANTIDAD_EMPLEADOS",
CASE 
    WHEN id_sucursal = 10 THEN 'Sucursal Las Condes'
    WHEN id_sucursal = 20 THEN 'Sucursal Santiago Centro'
    WHEN id_sucursal = 30 THEN 'Sucursal Providencia'
    WHEN id_sucursal = 40 THEN 'Sucursal Vitacura'
END AS "SUCURSAL",
TO_CHAR(AVG(sueldo_emp), '$9G999G999') AS "SUELDO_PROMEDIO"
FROM EMPLEADO
WHERE sueldo_emp > &sueldo_emp
GROUP BY id_categoria_emp, id_sucursal
ORDER BY "SUELDO_PROMEDIO" DESC;

-- [CASO 3]
SELECT id_tipo_propiedad AS "CODIGO_TIPO",
CASE 
    WHEN id_tipo_propiedad = 'A' THEN 'CASA'
    WHEN id_tipo_propiedad = 'B' THEN 'DEPARTAMENTO'
    WHEN id_tipo_propiedad = 'C' THEN 'LOCAL'
    WHEN id_tipo_propiedad = 'D' THEN 'PARCELA SIN CASA'
    WHEN id_tipo_propiedad = 'E' THEN 'PARCELA CON CASA'
END AS "DESCRIPCION_TIPO",
COUNT(*) AS "TOTAL_PROPIEDADES",
TO_CHAR(AVG(valor_arriendo), '$9G999G999') AS "PROMEDIO_ARRIENDO",
TO_CHAR(AVG(superficie), '999G999D00') AS "PROMEDIO_SUPERFICIE",
TO_CHAR(AVG(valor_arriendo / superficie), '$99G999') AS "VALOR_ARRIENDO_M2",
CASE
    WHEN AVG(valor_arriendo / superficie) < 5000 THEN 'Economico'
    WHEN AVG(valor_arriendo / superficie) BETWEEN 5000 AND 10000 THEN 'Medio'
    WHEN AVG(valor_arriendo / superficie) > 10000 THEN 'Alto'
END AS "CLASIFICACION"
FROM PROPIEDAD
GROUP BY id_tipo_propiedad
ORDER BY "VALOR_ARRIENDO_M2" DESC;