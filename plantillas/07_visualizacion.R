# Capítulo 7. Visualización de datos para la investigación
# Programación para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534442
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/programacion-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/publicaciones.csv")) download.file("https://pablosancheznunez.com/programacion-investigacion/datos/publicaciones.csv", "datos/publicaciones.csv", mode = "wb")


# ----------------------------------------------------------------------
# 3. Gráficos con R
# ----------------------------------------------------------------------
p <- read.csv("datos/publicaciones.csv")
clave <- toupper(p$revista)                               # unificar mayúsculas:
canon <- tapply(p$revista, clave, function(x) names(which.max(table(x))))
p$revista <- canon[clave]                                 # la forma más frecuente de cada revista
n <- sort(table(p$revista))                               # ordenar de menor a mayor
op <- par(mar = c(4, 19, 3, 1))                           # margen izquierdo para las etiquetas
barplot(n, horiz = TRUE, las = 1, col = "#2a78d6", border = NA,
        main = "Tres revistas reúnen más de la\nmitad de los artículos", cex.main = 0.95,
        xlab = "Número de artículos")
par(op)


# ----------------------------------------------------------------------
# Ejercicio 7.1 · Medias por año (R)
# ----------------------------------------------------------------------
# (preparación del ejercicio)
p <- read.csv("datos/publicaciones.csv")
p$anio <- suppressWarnings(as.integer(as.numeric(p$anio)))
p <- p[!is.na(p$anio) & !is.na(p$citas), ]

# EJERCICIO: completa los huecos ______
medias <- tapply(p$citas, p$anio, ______)
round(medias, 1)
