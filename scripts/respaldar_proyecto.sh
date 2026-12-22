#!/bin/bash
# Crea un respaldo nuevo de /srv/proyecto en el directorio indicado.

if [ "$#" -ne 1 ]; then
    printf 'Uso: %s DIRECTORIO_DESTINO\n' "$0" >&2
    exit 2
fi

origen=/srv/proyecto
if [ ! -d "$origen" ] || [ ! -r "$origen" ] || [ ! -x "$origen" ]; then
    printf 'Error: no se puede leer el directorio %s.\n' "$origen" >&2
    exit 1
fi

if [ ! -d "$1" ] || [ ! -w "$1" ] || [ ! -x "$1" ]; then
    printf 'Error: el destino debe ser un directorio accesible con permiso de escritura: %s\n' "$1" >&2
    exit 2
fi

origen="$(realpath -e -- "$origen")" || exit 1
destino="$(realpath -e -- "$1")" || exit 2
case "$destino/" in
    "$origen/"*)
        printf 'Error: el destino debe estar fuera de %s.\n' "$origen" >&2
        exit 2
        ;;
esac

# mktemp crea un directorio privado y evita elegir el mismo nombre dos veces.
if ! respaldo="$(mktemp -d -- "$destino/proyecto-XXXXXXXX")"; then
    printf 'Error: no se pudo crear el directorio del respaldo.\n' >&2
    exit 1
fi

# Si rsync falla, la copia queda identificada como incompleta.
en_copia="$respaldo/incompleto"
if ! rsync -rlpt -- "$origen/" "$en_copia/"; then
    printf 'Error: no se completó el respaldo. Revisa %s.\n' "$respaldo" >&2
    exit 1
fi

if ! mv -T -- "$en_copia" "$respaldo/proyecto"; then
    printf 'Error: no se pudo finalizar el respaldo en %s.\n' "$respaldo" >&2
    exit 1
fi

printf 'Respaldo completado: %s\n' "$respaldo/proyecto"
