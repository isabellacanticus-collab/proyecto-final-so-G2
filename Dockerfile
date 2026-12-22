# Usa la distribución base asignada al Grupo 02.
FROM debian:bookworm

# Instala Git, curl, Nano y GCC con las cabeceras para compilar programas en C.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl gcc git libc6-dev nano

# Crea un usuario sin privilegios de administrador y con directorio personal.
RUN useradd --create-home --shell /bin/bash estudiante

# Ejecuta el contenedor como el usuario sin privilegios.
USER estudiante

# Inicia la sesión dentro del directorio personal de estudiante.
WORKDIR /home/estudiante
