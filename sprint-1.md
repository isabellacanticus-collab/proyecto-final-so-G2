## Objetivo
Montar dos máquinas virtuales Linux en VirtualBox, configurar red y SSH, y dejar instantáneas limpias.

## Entorno usado
- Host: Windows 11 Pro, Ryzen 9 7900X, 32 GB RAM, VirtualBox 7.2.22 + Extension Pack.
- VM gráfica: `g02-grafica` (Linux Mint 22.3 Cinnamon), usuario `laura`.
- VM consola: `g02-consola` (Rocky Linux 9.9), usuario `javier`.

## Código del sprint
Código: `YD02-CKD4` 

---

## Punto 1 — VM gráfica (Linux Mint)
**Responsable:** Laura Sofia Gil Torres

<img width="1267" height="147" alt="Codigo sprint 1 Mint" src="https://github.com/user-attachments/assets/20e91bf8-bf2c-48b2-8676-496f74cb17dc" />


### Qué hicimos
Instalamos Linux Mint 22.3 en VirtualBox (`g02-grafica`) con particionado manual, configuramos 2 navegadores y 2 editores.

### Particiones (justificación)
- `/` (17 GB): sistema operativo, programas y actualizaciones.
- `swap` (2 GB): memoria de intercambio de respaldo para la VM (4 GB RAM).
- `/home` (7 GB aprox.): archivos de usuario separados del sistema.
  
<img width="2557" height="1380" alt="Editor particiones grafica" src="https://github.com/user-attachments/assets/644df606-e300-47dd-b5f0-7d86b3a51f41" />

### Comandos
```
date
lsblk
df -h
cat /etc/fstab
```

<img width="1025" height="765" alt="lsblk , df -h , cat _etc_fstab grafica" src="https://github.com/user-attachments/assets/c68fdc09-ecb9-4b40-b5ed-bc9f15a7d101" />

### Evidencia de los navegadores y editores

<img width="651" height="440" alt="Navegadores y editores funcionales (1)" src="https://github.com/user-attachments/assets/0c6b2ff1-a4cc-4a6f-be0c-9e248d02a1f0" />

Aqui se evidencia la descarga y verificación de los navegadores y editores.

**Navegadores:** Google Chrome y Firefox
**Editores:** Xed y Nano

## Punto 2 — VM consola (Rocky Linux)
**Responsable:** Isabella Canticus Zambrano

### Qué hicimos
Instalamos Rocky Linux 9.9 en g02-consola con particionado manual y se instalaron las herramientas solicitadas.

### Particiones (justificación)
- `/` (10 GB): sistema y paquetes base.
- `/var` (10 GB): datos variables; Docker/Minikube usan `/var/lib/docker`.
- `swap` (1 GB): intercambio para 2 GB de RAM.
- `/home` (3 GB): archivos de usuario separados del sistema.
- `/boot` (1 GB): archivos de arranque del sistema y kernel.
<img width="2557" height="1377" alt="Editor particiones consola" src="https://github.com/user-attachments/assets/feb23d04-3add-4cae-bc1f-996ff6af65c2" />

### Comandos
```
date
lsblk
df -h
cat /etc/fstab
sudo dnf install -y make rsync curl git wget
make --version
rsync --version | head -n 1
curl --version | head -n 1
git --version
wget --version | head -n 1
```
<img width="1282" height="673" alt="lsblk, df -h, cat _etc_stab consola" src="https://github.com/user-attachments/assets/b1b6077b-5932-40c1-94cb-386112e65af8" />


### Evidencias
<img width="747" height="65" alt="Codigo sprint 1 Rocky" src="https://github.com/user-attachments/assets/e59ca7aa-80b9-4446-8a6d-ba2fbfc349af" />
<img width="1282" height="805" alt="5 herracmientas consola" src="https://github.com/user-attachments/assets/3ce8f041-7669-44e7-b796-5ff24ae4bf7b" />

### Explicación breve
Se usó instalación personalizada (Custom) en Anaconda y se comprobó la instalación de herramientas.


## Punto 3 — Red
**Responsable:** Javier Alejandro Baquero Salcedo

### Qué hicimos
Configuramos 2 adaptadores (NAT y solo-anfitrión) y verificamos conectividad entre VMs.

### Comandos
```
date
ip a
ping -c 4 192.168.56.11   # Mint -> Rocky
ping -c 4 192.168.56.10   # Rocky -> Mint
```

### Evidencias
<img width="1018" height="447" alt="Ip a Mint" src="https://github.com/user-attachments/assets/fcea837e-1563-4acf-8de6-9269982ad9ad" />
<img width="1020" height="358" alt="Ip a Rocky" src="https://github.com/user-attachments/assets/40dc98c2-3435-45d6-afe4-3d7f8cd5c390" />
<img width="1277" height="370" alt="Verificación ping Mint a Rocky" src="https://github.com/user-attachments/assets/bb65cb9a-b3c4-4858-9fef-90765d620424" />
<img width="1272" height="225" alt="Verificación ping Rocky a Mint" src="https://github.com/user-attachments/assets/ed61f02b-2ce0-4803-8e4e-2ddb031836b2" />

### Explicaciòn
NAT nos da internet y la red host-only o solo-anfitrion permite comunicar las VMs. IPs 192.168.56.10 (Mint) y 192.168.56.11 (Rocky).


## Punto 4 — SSH
**Responsable:** Javier Alejandro Baquero Salcedo

### Qué hicimos
Conectamos por SSH desde g02-grafica hacia g02-consola.

### Comandos
# Rocky
```
sudo systemctl enable --now sshd
```
# Mint
```
ssh javier@192.168.56.11
hostname
```

## Evidencias
<img width="1022" height="312" alt="Conexion ssh Mint a Rocky" src="https://github.com/user-attachments/assets/f878f315-98dd-4bfe-af2a-856b5dfbad7b" />

### Explicación
Se inició sesión remota desde Mint a Rocky usando la IP host-only y comprobamos acceso con hostname.


## Punto 5 — Instantáneas
**Responsable:** Laura Sofia Gil Torres / Isabella Canticus Zambrano

### Qué hicimos
Se creó una instantánea por VM con nombre instalacion-limpia, con la VM apagada y la instalación terminada.

### Evidencias

# g02-consola
<img width="2557" height="1381" alt="Instalacion limpia consola" src="https://github.com/user-attachments/assets/bbbcbc51-a07c-461f-bca0-e7b2b8f28b55" />

# g02-grafica
<img width="2556" height="1372" alt="Instalacion limpia grafica" src="https://github.com/user-attachments/assets/74f3152a-4471-4fbe-8a36-fcf98b2ae8d1" />




### Explicación 
Las instantáneas permiten volver al estado limpio de instalación.

## Video Sprint 1
- Enlace: (https://youtu.be/GIATADRSwCc)
- Duración: 2:47 minutos. 📹
- Participaciòn: Javier Alejandro Baquero Salcedo, Laura Sofia Gil Torres, Isabella Canticus Zambrano.
