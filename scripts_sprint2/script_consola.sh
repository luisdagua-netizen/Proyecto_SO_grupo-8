#!/bin/bash
#Script de consola: auditoria de directorio con validaciones y exit codes

#validacion 1: verificar que se reciba exactamente un argumento
if [ -z "$1" ]; then 
echo "ERROR [codigo 1]: Debes indicar la ruta de un directorio."
echo "Uso: $0 /ruta/del/directorio"
exit 1
fi

RUTA="$1"

#Validacion 2: verificar que el directorio exista
if [ ! -d "$RUTA" ]; then
echo "Error [Codigo 2]: El directorio "$RUTA" no existe."
exit 2
fi

#Funcion de conteo e inspeccion
auditar_directorio() {
local dir="$1"
local total=0
echo "== AUDITORIA DE DIRECTORIO: $dir =="
for item in "$dir"/*; do
if [ -e "$item" ]; then
total=$((total + 1))
ls -ldh "$item"
fi
done
echo "Total de elementos encontrados: $total"
}

auditar_directorio "$RUTA"
echo "Auditoria completada correctamente."
exit 0
