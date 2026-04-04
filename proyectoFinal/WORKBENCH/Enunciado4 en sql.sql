SELECT 
    c.nipCliente AS cliente_nip,
    c.nombre AS cliente_nombre,
    COUNT(*) AS numero_cocinas
FROM CLIENTE c
JOIN COMPRA co ON co.CLIENTE_nipCliente = c.nipCliente
GROUP BY c.nipCliente, c.nombre
ORDER BY numero_cocinas DESC
limit 10;
