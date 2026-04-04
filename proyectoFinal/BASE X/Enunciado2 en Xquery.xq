let $fabricantes := /mysqldump/database[@name='VentaCocinas']/table_data[@name='fabricante']/row
let $muebles := /mysqldump/database[@name='VentaCocinas']/table_data[@name='mueble']/row
let $paneles := /mysqldump/database[@name='VentaCocinas']/table_data[@name='panel']/row
let $encimeras := /mysqldump/database[@name='VentaCocinas']/table_data[@name='encimera']/row

for $f in $fabricantes
let $f_nombre := $f/field[@name='nombre']/text()
let $muebles_f := $muebles[field[@name='FABRICANTE_nombre'] = $f_nombre]
let $paneles_f := distinct-values($paneles[field[@name='MUEBLE_codigo'] = $muebles_f/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
let $encimeras_f := distinct-values($encimeras[field[@name='MUEBLE_codigo'] = $muebles_f/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
return
<resultado>
  <fabricante>{$f_nombre}</fabricante>
  <paneles_producidos>{count($paneles_f)}</paneles_producidos>
  <encimeras_producidas>{count($encimeras_f)}</encimeras_producidas>
</resultado>
