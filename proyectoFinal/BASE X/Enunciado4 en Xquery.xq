let $clientes := /mysqldump/database[@name='VentaCocinas']/table_data[@name='cliente']/row
let $compras := /mysqldump/database[@name='VentaCocinas']/table_data[@name='compra']/row

let $clientes_con_compras :=
  for $c in $clientes
  let $num_cocinas := count($compras[field[@name='CLIENTE_nipCliente'] = $c/field[@name='nipCliente']/text()])
  return
    <cliente>
      <nip>{$c/field[@name='nipCliente']/text()}</nip>
      <nombre>{$c/field[@name='nombre']/text()}</nombre>
      <numero_cocinas>{$num_cocinas}</numero_cocinas>
    </cliente>

return
<resultados>
{
  for $cl in $clientes_con_compras
  order by xs:integer($cl/numero_cocinas) descending
  return
    if (position() <= 10) then $cl else ()
}
</resultados>
