SELECT
    d.nombre AS distribuidor,
    di.ciudad,
    di.estado,
    di.pais
FROM DISTRIBUIDOR d
LEFT JOIN DIRECCION di
    ON d.DIRECCION_idDireccion = di.idDireccion
	LIMIT 10;
