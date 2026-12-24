# Capítulo 10. Reproducibilidad computacional
# Programación para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534442
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/programacion-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/brutos/articulos.csv")) download.file("https://pablosancheznunez.com/programacion-investigacion/datos/brutos/articulos.csv", "datos/brutos/articulos.csv", mode = "wb")
if (!file.exists("datos/publicaciones.csv")) download.file("https://pablosancheznunez.com/programacion-investigacion/datos/publicaciones.csv", "datos/publicaciones.csv", mode = "wb")
if (!file.exists("datos/resumenes.csv")) download.file("https://pablosancheznunez.com/programacion-investigacion/datos/resumenes.csv", "datos/resumenes.csv", mode = "wb")


# ----------------------------------------------------------------------
# 4. El azar, bajo control
# ----------------------------------------------------------------------
set.seed(2026); a <- mean(sample(1:100, 10))
set.seed(2026); b <- mean(sample(1:100, 10))
c(a = a, b = b, iguales = identical(a, b))
