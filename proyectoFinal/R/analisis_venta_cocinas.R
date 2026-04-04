library(ggplot2)
library(dplyr)
library(GGally)


ventas <- read.csv("ventas_distribuidor.csv")
muebles <- read.csv("muebles.csv")
clientes <- read.csv("clientes_compras.csv")
montadores <- read.csv("montadores.csv")



#Estadística descriptiva de muebles

summary(muebles[, c("Ancho", "Alto", "Largo")])

# Estadística de ventas por distribuidor
ventas_resumen <- ventas %>%
  group_by(Distribuidor) %>%
  summarise(TotalVendidas = sum(Total_Cocinas))

#Estadística de montadores
summary(montadores$Total_Montajes)


#Histograma de alturas de muebles
qplot(muebles$Alto,
      bins = 10,
      main = "Distribución de la altura de los muebles",
      xlab = "Altura (cm)",
      ylab = "Frecuencia")


#Ventas por distribuidor
ggplot(ventas, aes(x = Distribuidor, y = Total_Cocinas)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(
    title = "Número de cocinas vendidas por distribuidor",
    x = "Distribuidor",
    y = "Total de cocinas vendidas"
  ) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))



#Altura de muebles Densidad
ggplot(muebles, aes(x = Alto)) +
  geom_density(fill = "steelblue", alpha = 0.5) +
  labs(
    title = "Densidad de la altura de los muebles",
    x = "Altura (cm)",
    y = "Densidad"
  )


#distribución del número de cocinas compradas por cliente
ggplot(clientes, aes(x = Cocinas_Compradas)) +
  geom_density(fill = "steelblue", alpha = 0.5) +
  labs(
    title = "Densidad de cocinas compradas por cliente",
    x = "Número de cocinas",
    y = "Densidad"
  )




#Detectar valores atipicos de la altura de los muebles
ggplot(muebles, aes(y = Alto)) +
  geom_boxplot(fill = "orange") +
  labs(
    title = "Boxplot de la altura de los muebles",
    y = "Altura (cm)"
  )


#Gráfica de dispersión
# Ancho vs Largo
ggplot(muebles, aes(x = Ancho, y = Largo)) +
  geom_point(color = "darkred") +
  labs(
    title = "Relación entre ancho y largo de los muebles",
    x = "Ancho (cm)",
    y = "Largo (cm)"
  )

# Ancho vs Alto
ggplot(muebles, aes(x = Ancho, y = Alto)) +
  geom_point(color = "darkgreen") +
  labs(
    title = "Relación entre ancho y altura de los muebles",
    x = "Ancho (cm)",
    y = "Altura (cm)"
  )

