#!/bin/bash
# Script: organiza archivos de una carpeta por extensión.
# Uso: ./organizar_archivos.sh [carpeta]

# Función que organiza los archivos de la carpeta recibida como parámetro
organizar_archivos() {
  local carpeta="$1"

  # If: valida que la carpeta exista
  if [ ! -d "$carpeta" ]; then
    echo "Error: la carpeta '$carpeta' no existe."
    return 1
  fi

  echo "Organizando archivos en: $carpeta"

  # Ciclo: recorre cada elemento dentro de la carpeta
  for archivo in "$carpeta"/*; do
    # If: solo procesa archivos (no carpetas)
    if [ -f "$archivo" ]; then
      extension="${archivo##*.}"

      # Si no tiene extensión, se guarda en una carpeta aparte
      if [ "$extension" = "$archivo" ]; then
        extension="sin_extension"
      fi

      destino="$carpeta/$extension"
      mkdir -p "$destino"
      mv "$archivo" "$destino/"
      echo "Movido: $(basename "$archivo") -> $extension/"
    fi
  done

  echo "Organización completada."
}

# Carpeta a organizar (si no se mete un argumento, usa ~/ArchivosPrueba)
CARPETA="${1:-$HOME/ArchivosPrueba}"

organizar_archivos "$CARPETA"

# Muestra la salida para cuando se ejecuta desde el lanzador
read -p "Presiona Enter para salir..."
