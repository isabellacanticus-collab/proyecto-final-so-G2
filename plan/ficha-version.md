# Ficha de verificación de versión · Grupo 02

## ¿Qué es esta ficha?
Antes de descargar una distribución hay que comprobar que su versión sirve para el proyecto. Esta ficha es la prueba de que lo comprobamos. Se llena una vez por cada distribución del grupo (la gráfica, la de consola y la imagen base del Dockerfile) y cada respuesta lleva el enlace de donde sacamos el dato.

**Distribuciones del grupo 02:** Linux Mint (gráfica), Rocky Linux (consola) y Debian (imagen base del Dockerfile).  
**Arquitectura objetivo:** x86_64 (amd64), compatible con el host Ryzen 9 7900X y VirtualBox 7.2.22.

---

## Linux Mint (VM gráfica) — `g02-grafica`

| Pregunta | Respuesta | Enlace donde lo comprobamos |
|---|---|---|
| Versión elegida y fecha de lanzamiento | Linux Mint 22.3 "Zena" (Cinnamon Edition), 64-bit. Lanzamiento: enero de 2026. Base: Ubuntu 24.04 LTS (Noble). | https://linuxmint.com/download.php · https://blog.linuxmint.com/ |
| Hasta cuándo recibe actualizaciones de seguridad | Soporte hasta abril de 2029 (serie Mint 22.x, soporte LTS de 5 años). | https://linuxmint.com/download_all.php |
| Requisitos de hardware y si funciona en VirtualBox | Requisitos: 2 GB RAM (4 GB recomendados), 20 GB disco, resolución 1024x768. Funciona en VirtualBox. En nuestro caso: 4 GB RAM, 2 vCPU, 25 GB disco, 128 MB video. | https://linuxmint.com/faq.php · https://linuxmint.com/documentation.php |
| ¿El instalador permite particionado manual? | Sí. En el instalador, opción **"Something else" (Algo más)** para crear/editar particiones manualmente. | https://linuxmint-installation-guide.readthedocs.io/en/latest/install.html |
| Guía oficial para instalar Docker Engine en esa familia | Mint está basado en Ubuntu; para Docker se usa la guía oficial de Docker para Ubuntu (documentando que Mint es derivada). | https://docs.docker.com/engine/install/ubuntu/ |
| Imagen base del Dockerfile para esa versión | No aplica como imagen base del proyecto (la imagen base asignada al grupo es Debian). Esta distribución se usa como VM gráfica. | https://hub.docker.com/_/debian |

**Nota de recursos (VM gráfica):** Asignaremos **4 GB RAM, 2 CPU, 25 GB disco** a `g02-grafica`. Se eligen 4 GB porque Cinnamon funciona mejor con ese valor y el host dispone de 32 GB. Usuario principal: `laura`.

---

## Rocky Linux (VM consola) — `g02-consola`

| Pregunta | Respuesta | Enlace donde lo comprobamos |
|---|---|---|
| Versión elegida y fecha de lanzamiento | Rocky Linux 9.9 (Blue Onyx), x86_64. Versión de la rama 9.x verificada en la página oficial de descargas al momento de la descarga. | https://rockylinux.org/download · https://docs.rockylinux.org/release_notes/ |
| Hasta cuándo recibe actualizaciones de seguridad | La rama Rocky Linux 9 recibe mantenimiento de seguridad hasta el **31 de mayo de 2032** (fin de vida de la rama 9). | https://wiki.rockylinux.org/rocky/version/ |
| Requisitos de hardware y si funciona en VirtualBox | Requisitos mínimos: 2 GB RAM, 2 CPU, 20 GB disco. Funciona en VirtualBox. En nuestro caso: 2 GB RAM (se subirá a 4 GB en Sprint 3 para Minikube), 2 CPU, 25 GB disco. | https://docs.rockylinux.org/guides/installation/ |
| ¿El instalador permite particionado manual? | Sí. El instalador Anaconda ofrece **"Custom" (Personalizada)** en "Installation Destination / Destino de instalación". | https://docs.rockylinux.org/guides/installation/ |
| Guía oficial para instalar Docker Engine en esa familia | Docker documenta instalación para CentOS/RHEL; Rocky es compatible por familia RHEL. Se usará la guía oficial de Docker para CentOS/RHEL y se documentará la adaptación a Rocky. | https://docs.docker.com/engine/install/centos/ |
| Imagen base del Dockerfile para esa versión | No aplica como imagen base del proyecto (la imagen base asignada al grupo es Debian). Esta distribución se usa como VM de consola. | https://hub.docker.com/_/rockylinux |

**Nota de recursos (VM consola):** Asignaremos **2 GB RAM, 2 CPU, 25 GB disco** a `g02-consola` (cumple requisito del proyecto). En Sprint 3 se aumentará la RAM a **4 GB** para Minikube (mínimo exigido: 3 GB). Usuario principal: `javier`.

**Particiones usadas (disco 25 GB):** `/` = 10 GB, `/var` = 10 GB, `swap` = 1 GB, `/home` = 4 GB. Se justifica `/var` con 10 GB porque Docker/Minikube almacenan datos en `/var/lib/docker`.

---

## Debian (Imagen base del Dockerfile)

| Pregunta | Respuesta | Enlace donde lo comprobamos |
|---|---|---|
| Versión elegida y fecha de lanzamiento | Debian 12 "Bookworm" (stable). Publicación inicial: 10 de junio de 2023. Se usará la etiqueta `debian:bookworm`/`debian:12`. | https://www.debian.org/releases/bookworm/ · https://www.debian.org/releases/ |
| Hasta cuándo recibe actualizaciones de seguridad | Debian 12: soporte LTS hasta el 30 de junio de 2028 (según calendario LTS de Debian). | https://wiki.debian.org/LTS |
| Requisitos de hardware y si funciona en VirtualBox | Se usará como **imagen base de contenedor** (no como VM del proyecto). Como referencia, Debian funciona en entornos virtualizados y su imagen oficial se ejecuta en Docker. | https://www.debian.org/releases/bookworm/amd64/ch02s05.en.html |
| ¿El instalador permite particionado manual? | No aplica para uso como contenedor. (En instalación tradicional Debian sí permite particionado manual; en este proyecto se usa como imagen base Docker). | https://www.debian.org/releases/bookworm/amd64/ |
| Guía oficial para instalar Docker Engine en esa familia | Guía oficial de Docker para Debian (familia Debian/apt). | https://docs.docker.com/engine/install/debian/ |
| Imagen base del Dockerfile para esa versión | Sí. Existe imagen oficial en Docker Hub: `debian:bookworm` / `debian:12`. Gestor de paquetes: `apt`. | https://hub.docker.com/_/debian |
