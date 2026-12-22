# Plan de trabajo · Grupo 02 (G2)

## Identificación
- **Curso:** Sistemas Operativos 750001C — Universidad del Valle, Sede Yumbo.
- **Grupo:** 02.
- **Repositorio:** https://github.com/isabellacanticus-collab/proyecto-final-so-G2
- **Sitio web:** https://isabellacanticus-collab.github.io/proyecto-final-so-G2/
- **Nombres de VM (rúbrica):** `g02-grafica` y `g02-consola`.
- **Usuario principal por VM:** `g02-grafica` → `laura` · `g02-consola` → `javier`.

## ¿Para qué sirve este archivo?
Dice quién hace qué. El docente lo usa para revisar commits (cada integrante toca los archivos de su parte) y en la sustentación, donde cada integrante explica **la parte que aquí dice que hizo**. Si cambiamos de parte durante el proyecto, lo actualizamos aquí con un commit.

## Integrantes y roles generales

| Integrante | Rol general | Responsabilidad principal |
|---|---|---|
| Javier Alejandro Baquero Salcedo (2478157) | Coordinación, red/SSH e integración | Coordina entregas, configura/verifica red y SSH, integra la página del sprint, controla calidad de evidencias y entrega el enlace en campus. |
| Laura Sofia Gil Torres (2570025) | VM gráfica y montaje en host | Opera el PC anfitrión/VirtualBox, instala y documenta `g02-grafica` (Linux Mint), particionado, software base e instantánea. |
| Isabella Canticus Zambrano (2560728) | VM consola y validación técnica | Instala y documenta `g02-consola` (Rocky Linux), particionado, herramientas base, validaciones técnicas e instantánea. |

## Reparto específico Sprint 1 (Montaje)

| Integrante | Parte técnica que lidera | Qué debe demostrar | Archivos/carpeta propios |
|---|---|---|---|
| Laura Sofia Gil Torres | VM gráfica `g02-grafica` (Linux Mint 22.3) | Creación VM, particionado manual (`/`, `swap`, `/home`), 2 navegadores + 2 editores, evidencias `lsblk/df -h/fstab`, instantánea `instalacion-limpia`. | `capturas/sprint1/mint/`, sección Mint en `sprint-1.md` (o página sprint 1 del sitio). |
| Isabella Canticus Zambrano | VM consola `g02-consola` (Rocky Linux 9.9) | Creación VM (25 GB/2 CPU/2 GB), particionado manual (`/`, `/var`, `swap`, `/home`), instalación/verificación de `make rsync curl git wget`, evidencias `lsblk/df -h/fstab`, instantánea. | `capturas/sprint1/rocky/`, sección Rocky en `sprint-1.md`. |
| Javier Alejandro Baquero Salcedo | Red, SSH e integración | Configuración NAT + solo-anfitrión, `ip a` en ambas, `ping` en ambos sentidos, SSH desde gráfica a consola, consolidación de página Sprint 1, checklist de rúbrica y entrega en campus. | `capturas/sprint1/red/`, sección Red/SSH en `sprint-1.md`, `README.md`, `plan/`. |

## Modalidad de trabajo
- Cada integrante trabaja y aporta cambios desde su propio equipo sincronizando con Git/GitHub.
- El montaje/ejecución de las VMs se centraliza en el PC de Laura por capacidad de hardware (Windows 11 Pro 64-bit, Ryzen 9 7900X, 32 GB RAM, ~500 GB libres, VirtualBox 7.2.22).
- Laura opera el host/VirtualBox compartiendo pantalla por Google Meet; Isabella y Javier lideran sus bloques, indican procedimientos/comandos, validan evidencias y redactan su documentación.
- Cada integrante debe aparecer en el video mostrando su parte (nombre + qué hizo) y poder defenderla en la sustentación.

## Fechas de los sprints (Sede Yumbo)

| Sprint | Cierre (Yumbo) | Qué entregamos |
|---|---|---|
| 0 · Arranque | viernes 20 de noviembre de 2026, 11:55 p. m. | Repositorio público con la carpeta `plan/` |
| 1 · Montaje | viernes 27 de noviembre de 2026, 11:55 p. m. | Dos VMs (Linux Mint y Rocky Linux), red, SSH, instantáneas, página Sprint 1, video 3 min |
| 2 · Servicios | viernes 11 de diciembre de 2026, 11:55 p. m. | Usuarios, firewall, scripts, procesos y Docker |
| 3 · Cierre | viernes 18 de diciembre de 2026, 11:55 p. m. | Imagen en Docker Hub, Kubernetes y sitio completo |

## Reglas del grupo
- Cada integrante edita su propio archivo o carpeta. Si alguien necesita tocar el de otro, avisa por el grupo antes.
- Cada integrante hace al menos **2 commits po
