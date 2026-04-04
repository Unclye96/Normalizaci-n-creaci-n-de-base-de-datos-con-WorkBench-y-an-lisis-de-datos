SELECT 
    f.nombre AS fabricante,
    COUNT(DISTINCT p.MUEBLE_codigo) AS paneles_producidos,
    COUNT(DISTINCT e.MUEBLE_codigo) AS encimeras_producidas
FROM FABRICANTE f
LEFT JOIN MUEBLE m 
    ON m.FABRICANTE_nombre = f.nombre
LEFT JOIN PANEL p 
    ON p.MUEBLE_codigo = m.codigo
LEFT JOIN ENCIMERA e 
    ON e.MUEBLE_codigo = m.codigo
GROUP BY f.nombre
LIMIT 10;
