## Objetivo
Construir una imagen Docker propia con base Debian, publicarla en Docker Hub y desplegarla en Kubernetes con Minikube en la VM de consola, comprobando réplicas, escalado y recreación de pods.

## Entorno usado
- Host: Windows 11 Pro, Ryzen 9 7900X, 32 GB RAM, VirtualBox 7.2.22.
- VM gráfica: `g02-grafica` (Linux Mint 22.3 Cinnamon), usuario `laura`.
- VM consola: `g02-consola` (Rocky Linux 9.9), usuario `javier`.

## Código del sprint
Código: `YD02-CKD4` (registrado en `~/codigo_sprint3.txt` en ambas VMs).

### Evidencias
![Código del Sprint 3 en Mint](capturas/sprint3/mint/codigo-sprint3.png)

![Código del Sprint 3 en Rocky](capturas/sprint3/rocky/codigo-sprint3.png)

---

## Punto 1 — Dockerfile e imagen Docker
**Responsable:** Isabella Canticus Zambrano

### Qué hicimos
Creamos el `Dockerfile` del Grupo 02 usando la distribución base asignada (`debian:bookworm`). La imagen instala las herramientas solicitadas, crea un usuario sin privilegios de administrador y deja configurado ese usuario como el usuario por defecto del contenedor.

### Dockerfile
- Archivo: [`Dockerfile`](Dockerfile)
- Base: `debian:bookworm`.
- Paquetes instalados: `git`, `curl`, `nano`, `gcc`, `libc6-dev` y `ca-certificates`.
- Usuario sin privilegios: `estudiante` (creado con directorio personal).
- Configuración final: `USER estudiante` y `WORKDIR /home/estudiante`.

### Comandos
```bash
date
cd ~/proyecto-final-so-G2
docker build -t g02-debian:1.0 .
docker image ls
docker image inspect g02-debian:1.0 --format '{{.Config.User}} {{.Config.WorkingDir}}'
```

### Evidencias
![Construcción de la imagen](capturas/sprint3/rocky/docker-build.png)

![Listado e inspección de la imagen](capturas/sprint3/rocky/docker-images.png)

### Explicación
Se construyó la imagen `g02-debian:1.0` a partir del `Dockerfile`. La inspección confirmó que la imagen usa el usuario `estudiante` y el directorio de trabajo `/home/estudiante`, cumpliendo el requisito de no ejecutar el contenedor como root.


## Punto 2 — Contenedor y publicación en Docker Hub
**Responsable:** Laura Sofia Gil Torres

### Qué hicimos
Ejecutamos un contenedor de prueba con la imagen `g02-debian:1.0`, verificamos su funcionamiento, lo detuvimos y eliminamos. Luego publicamos la imagen en Docker Hub y comprobamos que podía descargarse desde el registro.

### Comandos
```bash
date
docker run --name g02-s3-demo g02-debian:1.0 sh -c 'echo "usuario del contenedor: $(whoami)"'
docker ps -a
docker logs g02-s3-demo
docker exec g02-s3-demo whoami
docker inspect g02-s3-demo
docker stop g02-s3-demo
docker rm g02-s3-demo
docker ps -a --filter name=g02-s3-demo

docker tag g02-debian:1.0 laurasofiagilto16/g02-debian:1.0
docker push laurasofiagilto16/g02-debian:1.0
docker pull laurasofiagilto16/g02-debian:1.0
```

### Evidencias
![Ejecución del contenedor y docker ps](capturas/sprint3/rocky/contenedor-run-ps.png)

![Logs e inspect del contenedor](capturas/sprint3/rocky/contenedor-logs-inspect.png)

![Ejecución de comandos dentro del contenedor](capturas/sprint3/rocky/contenedor-exec.png)

![Detención del contenedor](capturas/sprint3/rocky/contenedor-stop.png)

![Eliminación del contenedor](capturas/sprint3/rocky/contenedor-rm.png)

![Push a Docker Hub](capturas/sprint3/rocky/dockerhub-push.png)

![Pull desde Docker Hub](capturas/sprint3/rocky/dockerhub-pull.png)

### Publicación
- README de la imagen: [`dockerhub/README.md`](dockerhub/README.md)
- Repositorio en Docker Hub: [laurasofiagilto16/g02-debian](https://hub.docker.com/r/laurasofiagilto16/g02-debian/tags)
- Etiqueta publicada: `1.0`
- Digest reportado por Docker Hub: `sha256:5749a52666fe6bb1ec95efe3d33b19c01b2f1bfe29953f304bcf05b5e6988512`

### Explicación
El contenedor `g02-s3-demo` se creó desde `g02-debian:1.0`. Con `docker logs` se comprobó que el usuario dentro del contenedor era `estudiante`. `docker exec` permitió ejecutar comandos dentro del contenedor para validar su funcionamiento. La inspección mostró el contenedor en estado `exited`, con código de salida `137` y `OOMKilled=false`. Después de detenerlo y eliminarlo, el filtro por nombre no devolvió filas. Finalmente, la imagen se publicó en Docker Hub y se verificó su descarga con `docker pull`.


## Punto 3 — Kubernetes con Minikube
**Responsable:** Javier Alejandro Baquero Salcedo

### Qué hicimos
Iniciamos Minikube en la VM de consola usando Docker como driver, sin `sudo` ni usuario `root`. Desplegamos la imagen publicada con un `Deployment` de 2 réplicas, verificamos los pods, escalamos a 4 réplicas, eliminamos un pod para comprobar su recreación y ejecutamos un comando dentro de un pod.

### Manifiesto
- Archivo: [`kubernetes/deployment.yaml`](kubernetes/deployment.yaml)
- Deployment: `g02-debian`
- Réplicas iniciales: `2`
- Imagen: `docker.io/laurasofiagilto16/g02-debian:1.0`
- Comando del contenedor: `sleep infinity`

### Comandos
```bash
date
minikube start --driver=docker
kubectl get nodes

kubectl apply -f kubernetes/deployment.yaml
kubectl get pods

kubectl scale deployment g02-debian --replicas=4
kubectl get pods

kubectl delete pod <nombre-de-un-pod>
kubectl get pods

kubectl exec -it <nombre-de-un-pod> -- whoami
kubectl exec -it <nombre-de-un-pod> -- pwd
```

### Evidencias
<!-- Adjuntar captura: minikube start --driver=docker sin sudo/root -->
![Inicio de Minikube con driver docker](capturas/sprint3/rocky/minikube-start.png)

![Nodo de Minikube en estado Ready](capturas/sprint3/rocky/minikube-nodo-ready.png)

<!-- Adjuntar captura: kubectl apply -f kubernetes/deployment.yaml -->
![Aplicación del manifiesto](capturas/sprint3/rocky/kubectl-apply.png)

![Pods iniciales del Deployment (2 réplicas)](capturas/sprint3/rocky/kubectl-get-pods-2.png)

<!-- Adjuntar captura: kubectl scale deployment g02-debian --replicas=4 -->
![Escalado del Deployment a 4 réplicas](capturas/sprint3/rocky/kubectl-scale.png)

![Pods después del escalado (4 réplicas)](capturas/sprint3/rocky/kubectl-get-pods-4.png)

<!-- Adjuntar captura: kubectl delete pod ... y kubectl get pods mostrando recreación -->
![Eliminación de un pod y recreación automática](capturas/sprint3/rocky/kubectl-delete-pod-recreacion.png)

![Ejecución de comandos dentro del pod](capturas/sprint3/rocky/kubectl-exec.png)

### Explicación
Minikube se ejecutó en la VM de consola `javier@g02-consola` con `--driver=docker`, sin usar `sudo` ni el usuario `root`. El manifiesto creó un Deployment con 2 réplicas del contenedor basado en la imagen publicada en Docker Hub. Luego se escaló el Deployment a 4 réplicas y se comprobó que Kubernetes pasó a mantener 4 pods en ejecución.

Al eliminar uno de los pods, Kubernetes creó otro automáticamente para reemplazarlo. Esto ocurre porque el Deployment administra un ReplicaSet, y el ReplicaSet compara continuamente el estado actual con el estado deseado; si el número de pods activos baja de 4, crea uno nuevo hasta volver al valor configurado.

Con `kubectl exec` se ejecutaron comandos dentro de un pod para comprobar que el contenedor estaba activo y que el usuario/directorio de trabajo correspondían a la imagen construida (`estudiante` en `/home/estudiante`).


## Video Sprint 3
- Enlace: (pendiente)
- Duración: (pendiente, máximo 5 minutos).
- Participación: Javier Alejandro Baquero Salcedo, Laura Sofia Gil Torres, Isabella Canticus Zambrano.
