# Sprint 2 · Servicios

| Equipo | Distribución | Usuario principal |
| --- | --- | --- |
| `g02-grafica` | Linux Mint | `laura` |
| `g02-consola` | Rocky Linux 9.9 | `javier` |

## Código del sprint

Se guardó y verificó `~/codigo_sprint2.txt` en las dos VMs. La captura de Mint corresponde a una sesión SSH con `laura@g02-grafica`.

![Código del Sprint 2 en Mint](capturas/sprint2/mint/codigo-sprint2-via-ssh.png)

![Código del Sprint 2 en Rocky](capturas/sprint2/rocky/codigo-sprint2.png)

## 1. Usuarios y grupo

En Rocky, `getent group proyecto` mostró a `javier`, `laura` e `isabella`. `ls -ld /srv/proyecto` mostró propietario `root`, grupo `proyecto` y permisos `drwxrws---`. Laura pudo listar la carpeta y el acceso de `invitado` fue denegado.

![Usuarios, grupo y accesos a srv/proyecto](capturas/sprint2/rocky/punto-1-usuarios-y-grupo.png)

## 2. sudo y permisos

`javier` pertenece a `wheel` y `sudo whoami` devolvió `root`. El intento de `sudo -n` con `invitado` no se ejecutó. La captura original muestra los cambios con `chmod` y `chown`. La comprobación con fecha muestra que el archivo conserva el modo `640` y el propietario y grupo `laura:proyecto`.

- [Pruebas de sudo, chmod y chown](capturas/sprint2/rocky/punto-2-sudo-y-permisos-original.png), captura original sin `date`.

![Verificación con fecha del grupo wheel y los permisos finales](capturas/sprint2/rocky/punto-2-permisos-verificacion.png)

## 3. Firewall

La captura de Rocky muestra `firewalld` en ejecución y la zona `public` con `ssh`, `cockpit` y `dhcpv6-client`. Las capturas de Mint muestran un intento fallido y una respuesta HTTP en el puerto `8080`.

![Estado de firewalld y servicios de la zona public](capturas/sprint2/rocky/punto-3-estado-firewall.png)

- [Primer curl al puerto 8080](capturas/sprint2/mint/punto-3-curl-fallido.png), captura original sin `date`.
- [Segundo curl al puerto 8080](capturas/sprint2/mint/punto-3-curl-exitoso.png), captura original sin `date`.

## 4. Llave SSH y actualización

Desde `laura@g02-grafica` se abrió una sesión con `ssh -o BatchMode=yes -o StrictHostKeyChecking=yes -o UpdateHostKeys=no -o ConnectTimeout=5 javier@192.168.56.11 'hostname; whoami'` sin solicitud de contraseña. En Rocky, `hostname` y `whoami` devolvieron `g02-consola` y `javier`. El historial de DNF registró que la transacción 3, `update -y`, terminó con éxito.

![Generación, copia y verificación de la llave SSH](capturas/sprint2/mint/punto-4-acceso-ssh.png)

![Actualización completada en el historial de DNF](capturas/sprint2/rocky/punto-4-actualizacion.png)

## 5. Script gráfico

- [Código del organizador de archivos](scripts/organizar_archivos.sh).
- `desktop-file-validate` terminó sin errores tras añadir `[Desktop Entry]` al lanzador del escritorio.
- La captura muestra el ícono y la ventana del organizador. Luego, una comprobación por SSH encontró el archivo de prueba en `~/ArchivosPrueba/txt/`.

![Organizador ejecutado desde el ícono del escritorio en Mint](capturas/sprint2/mint/punto-5-organizador-desde-icono.png)

## 6. Script de consola

- [Código del respaldo de /srv/proyecto](scripts/respaldar_proyecto.sh).
- Se encontró un respaldo finalizado en `~/respaldos-proyecto/`.
- El destino válido produjo un respaldo y retornó `0`. Al recibir la ruta de un archivo como destino, el script mostró un error y retornó `2`.

![Respaldo exitoso con código de salida 0](capturas/sprint2/rocky/punto-6-respaldo-exito.png)

![Destino rechazado con código de salida 2](capturas/sprint2/rocky/punto-6-respaldo-error.png)

## 7. Procesos

- [Código del ejercicio de proceso zombi](scripts/zombi.py).
- La captura de herramientas muestra `pgrep`, `pstree`, `top`, el cambio de prioridad de `5` a `10`, `ps` y la lectura de `/proc`. También muestra procesos en estado `S`.
- Se observó `ps` en estado `R`, un `sleep` en `S` y el otro en `T`. Al terminar los procesos de prueba, `kill` y `pkill` devolvieron `0`.
- En una sesión se ejecutó `zombi.py`. Desde otra, `ps -eo pid,ppid,stat,comm` mostró en estado `Z` el PID que Python imprimió para el hijo.

![Herramientas de procesos, prioridades y lectura de proc en Rocky](capturas/sprint2/rocky/punto-7-herramientas.png)

![Estados R, S y T y terminación de los procesos de prueba](capturas/sprint2/rocky/punto-7-estados-y-cierre.png)

![Salida de Python y fila del hijo en estado Z](capturas/sprint2/rocky/punto-7-zombi.png)

## 8. Docker Engine

- Docker Engine `29.10.2` se instaló en Rocky desde el [repositorio oficial de Docker para CentOS](https://docs.docker.com/engine/install/centos/), con paquetes para EL9.
- `docker.service` quedó activo y habilitado. Una sesión nueva de `javier` mostró el grupo `docker` y ejecutó `docker ps` sin `sudo`.
- El contenedor `hello-world` terminó con código `0` y su registro mostró `Hello from Docker!`.
- `docker info` devolvió `/var/lib/docker` como directorio de datos. `df -h /var/lib/docker` mostró que pertenece al sistema de archivos montado en `/var`.
- Referencia para la sustentación del equipo: [privilegios del grupo docker](https://docs.docker.com/engine/install/linux-postinstall/#manage-docker-as-a-non-root-user).

![Servicio, versiones y docker ps ejecutado sin sudo](capturas/sprint2/rocky/punto-8-version-y-acceso.png)

![Salida de hello-world en Rocky](capturas/sprint2/rocky/punto-8-hello-world.png)

![Docker Root Dir y sistema de archivos de var](capturas/sprint2/rocky/punto-8-almacenamiento.png)

## Entrega pendiente

- Enlazar el video del Sprint 2, de máximo cuatro minutos.
