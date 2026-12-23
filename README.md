# Proyecto Final · Sistemas Operativos 750001C

**Grupo 02.** Proyecto de la Universidad del Valle.

## Objetivo

Montar dos máquinas virtuales con Linux en VirtualBox, configurarlas, publicar en Docker Hub una imagen propia, desplegarla en Kubernetes y contar lo que hicimos en este sitio.

## Integrantes y lo que hizo cada uno

| Integrante | Parte del proyecto |
|---|---|
| Javier Alejandro Baquero Salcedo | Coordinación y repositorio |
| Laura Sofia Gil Torres | Máquinas virtuales y red |
| Isabella Canticus Zambrano | Docker, scripts y sitio web |

## Distribuciones del grupo

| VM gráfica | VM de consola | Imagen base del Dockerfile |
|---|---|---|
| Linux Mint | Rocky Linux | Debian |

La versión elegida y su verificación están en la [ficha de versión](plan/ficha-version.md). El reparto del trabajo está en el [plan de trabajo](plan/plan-de-trabajo.md).

## Páginas del proyecto

- [Sprint 0 · Arranque, paso a paso](plan/plan-de-trabajo.md)
- [Sprint 1 · Montaje](sprint-1.md)
- [Sprint 2 · Servicios](sprint-2.md)
- [Sprint 3 · Cierre](sprint-3.md)
- [Sitio Web · Enlace](https://isabellacanticus-collab.github.io/proyecto-final-so-G2/)

## Cuadro comparativo del instalador

Comparación de las dos distribuciones usadas en las máquinas virtuales.

| Aspecto | Linux Mint 22.3 (`g02-grafica`) | Rocky Linux 9.9 (`g02-consola`) |
|---|---|---|
| Instalador | Ubiquity (instalador de Linux Mint) | Anaconda |
| Herramienta de particionado | Opción **Something else** ( para particionado manual en el instalador de Mint/Ubiquity) | Opción **Custom** en *Installation Destination* ( para particionado manual en Anaconda) |
| Comando para instalar y actualizar paquetes | Instalar: `sudo apt install <paquete>` <br> Actualizar: `sudo apt update && sudo apt upgrade` | Instalar: `sudo dnf install <paquete>` <br> Actualizar: `sudo dnf update` |
| Firewall | `ufw` | firewalld (`firewall-cmd`) |
| Grupo de administradores | `sudo` | `wheel` |
| Comando para iniciar y detener servicios | Iniciar: `sudo systemctl start <servicio>` <br> Detener: `sudo systemctl stop <servicio>` | Iniciar: `sudo systemctl start <servicio>` <br> Detener: `sudo systemctl stop <servicio>` |

## Conclusiones

*Laura Sofia Gil Torres:* Aprendí demasiado sobre el uso de Linux en este proyecto hasta el punto de que iba entendiendo más y más la función de cada cosa y ejecutarla sin tener que mirar el comando, una dificultad que tuve fue a la hora trabajar con los contenedores del sprint 3 que la conexión provocaban una falla en la consola, lo que se hizo fue probar con un comando más corto y forzar el tiempo límite de espera antes del timeout y de ahi pudimos seguir, algo que haría diferente es que si me organizaria más a la hora de ejecución pero de resto agradezco mucho todas las enseñanzas que nos dejó esto.

## Uso de inteligencia artificial

*Google Gemini* para organizaciòn visual del github y algunas correcciones de opciones

*OpenCode* para revisiòn de cumplimientos de la rubrica

## Repositorio

https://github.com/isabellacanticus-collab/proyecto-final-so-G2
