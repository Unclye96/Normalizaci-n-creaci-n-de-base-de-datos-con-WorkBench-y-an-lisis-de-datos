let $cocinas := /mysqldump/database[@name='VentaCocinas']/table_data[@name='cocina']/row
let $muebles := /mysqldump/database[@name='VentaCocinas']/table_data[@name='mueble']/row
let $altos := /mysqldump/database[@name='VentaCocinas']/table_data[@name='alto']/row
let $bajos := /mysqldump/database[@name='VentaCocinas']/table_data[@name='bajo']/row
let $paneles := /mysqldump/database[@name='VentaCocinas']/table_data[@name='panel']/row
let $encimeras := /mysqldump/database[@name='VentaCocinas']/table_data[@name='encimera']/row

for $c in $cocinas
let $c_codigo := $c/field[@name='codigo']/text()
let $muebles_c := $muebles[field[@name='COCINA_codigo'] = $c_codigo]
let $altos_c := distinct-values($altos[field[@name='MUEBLE_codigo'] = $muebles_c/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
let $bajos_c := distinct-values($bajos[field[@name='MUEBLE_codigo'] = $muebles_c/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
let $paneles_c := distinct-values($paneles[field[@name='MUEBLE_codigo'] = $muebles_c/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
let $encimeras_c := distinct-values($encimeras[field[@name='MUEBLE_codigo'] = $muebles_c/field[@name='codigo']]/field[@name='MUEBLE_codigo']/text())
return
<resultado>
  <cocina>{$c_codigo}</cocina>
  <total_muebles>{count($muebles_c)}</total_muebles>
  <altos>{count($altos_c)}</altos>
  <bajos>{count($bajos_c)}</bajos>
  <paneles>{count($paneles_c)}</paneles>
  <encimeras>{count($encimeras_c)}</encimeras>
</resultado>
