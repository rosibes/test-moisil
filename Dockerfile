# Dockerfile = reteta cutiei.
# Fiecare linie e un pas din care se construieste "cutia" (imaginea).

# 1. Pornim de la o cutie deja facuta de altcineva: un mini-Linux
#    care are deja instalat nginx (un program ce serveste pagini web).
#    Nu construim de la zero - luam ceva gata si adaugam ce ne trebuie.
FROM nginx:alpine

# 2. Copiem pagina noastra din folderul curent, in interiorul cutiei,
#    exact acolo unde nginx cauta paginile de afisat.
COPY index.html /usr/share/nginx/html/index.html

# 3. Spunem ca aplicatia din cutie asculta pe portul 80 (portul web standard).
EXPOSE 80

# Gata. Cutia contine acum: mini-Linux + nginx + pagina noastra.
# Ruleaza identic pe orice calculator, oriunde.
