## Objetivo
Montar dos máquinas virtuales Linux en VirtualBox, configurar red y SSH, y dejar instantáneas limpias.

## Entorno usado
- Host: Windows 11 Pro, Ryzen 9 7900X, 32 GB RAM, VirtualBox 7.2.22 + Extension Pack.
- VM gráfica: `g02-grafica` (Linux Mint 22.3 Cinnamon), usuario `laura`.
- VM consola: `g02-consola` (Rocky Linux 9.9), usuario `javier`.

## Código del sprint
Código publicado por el docente: `YD02-CKD4` (guardado en `~/codigo_sprint1.txt` en ambas VMs).

---

## Punto 1 — VM gráfica (Linux Mint)
**Responsable:** Laura Sofia Gil Torres

### Qué hicimos
Instalamos Linux Mint 22.3 en VirtualBox (`g02-grafica`) con particionado manual, configuramos 2 navegadores y 2 editores.

### Particiones (justificación)
- `/` (17 GB): sistema operativo, programas y actualizaciones.
- `swap` (2 GB): memoria de intercambio de respaldo para la VM (4 GB RAM).
- `/home` (6 GB aprox.): archivos de usuario separados del sistema.

### Comandos
```bash
date
lsblk
df -h
cat /etc/fstab
