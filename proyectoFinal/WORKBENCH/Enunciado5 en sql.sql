SELECT m.nipMontador, m.Nombre,
       COUNT(mc.COCINA_codigo) AS Total
FROM MONTADOR m
JOIN MONTA mc 
  ON m.nipMontador = mc.MONTADOR_nipMontador
GROUP BY m.nipMontador, m.Nombre
HAVING COUNT(mc.COCINA_codigo) >
(
  SELECT AVG(cantidad)
  FROM (
    SELECT COUNT(*) AS cantidad
    FROM MONTA
    GROUP BY MONTADOR_nipMontador
  ) t
);
