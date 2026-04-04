let $distribuidores := /mysqldump/database[@name='VentaCocinas']/table_data[@name='distribuidor']/row
let $direcciones := /mysqldump/database[@name='VentaCocinas']/table_data[@name='direccion']/row

for $d at $pos in $distribuidores
let $dir := $direcciones[field[@name='idDireccion'] = $d/field[@name='DIRECCION_idDireccion']/text()]
return
if ($pos <= 10) then
  <resultado>
    <distribuidor>{$d/field[@name='nombre']/text()}</distribuidor>
    <ciudad>{if ($dir) then $dir/field[@name='ciudad']/text() else ()}</ciudad>
    <estado>{if ($dir) then $dir/field[@name='estado']/text() else ()}</estado>
    <pais>{if ($dir) then $dir/field[@name='pais']/text() else ()}</pais>
  </resultado>
else ()
