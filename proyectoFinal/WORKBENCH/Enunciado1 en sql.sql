SELECT 
    c.codigo AS cocina,
    COUNT(m.codigo) AS total_muebles
FROM COCINA c
JOIN MUEBLE m ON m.COCINA_codigo = c.codigo
GROUP BY c.codigo;
SELECT 
    c.codigo AS cocina,

    COUNT(DISTINCT a.MUEBLE_codigo) AS altos,
    COUNT(DISTINCT b.MUEBLE_codigo) AS bajos,
    COUNT(DISTINCT p.MUEBLE_codigo) AS paneles,
    COUNT(DISTINCT e.MUEBLE_codigo) AS encimeras

FROM COCINA c
LEFT JOIN MUEBLE m ON m.COCINA_codigo = c.codigo
LEFT JOIN ALTO a ON a.MUEBLE_codigo = m.codigo
LEFT JOIN BAJO b ON b.MUEBLE_codigo = m.codigo
LEFT JOIN PANEL p ON p.MUEBLE_codigo = m.codigo
LEFT JOIN ENCIMERA e ON e.MUEBLE_codigo = m.codigo

GROUP BY c.codigo;
