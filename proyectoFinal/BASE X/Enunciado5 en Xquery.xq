let $montadores := /mysqldump/database[@name='VentaCocinas']/table_data[@name='montador']/row
let $montas := /mysqldump/database[@name='VentaCocinas']/table_data[@name='monta']/row

(: 1. Contamos cuántas cocinas montó cada montador :)
let $montadores_con_total :=
  for $m in $montadores
  let $total := count($montas[field[@name='MONTADOR_nipMontador'] = $m/field[@name='nipMontador']/text()])
  return
    <montador>
      <nip>{$m/field[@name='nipMontador']/text()}</nip>
      <nombre>{$m/field[@name='Nombre']/text()}</nombre>
      <total>{$total}</total>
    </montador>

(: 2. Calculamos el promedio de cocinas montadas :)
let $promedio := avg(for $x in $montadores_con_total return xs:decimal($x/total))

(: 3. Filtramos montadores que superen el promedio :)
return
<resultado>
{
  for $m in $montadores_con_total
  where xs:decimal($m/total) > $promedio
  return $m
}
</resultado>
