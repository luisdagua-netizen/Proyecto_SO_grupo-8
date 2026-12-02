#!/bin/bash
#Script grafico: inventario y verificacion de archivos del proyecto
#Funcion que analiza archivos en un directorio
analizar_archivos() {
local carpeta="$1"
if [ -d "$carpeta" ]; then
echo "Analizando archivos en: $carpeta"
for archivo in "$carpeta"/*; do
if [ -f "$archivo" ]; then
echo " - Archivo: $(basename "$archivo") | Tamano: $(du -h "$archivo" | cut -f1)"
fi
done
else
echo "La carpeta $carpeta no existe."
fi
}
echo "== INVENTARIO DE ARCHIVOS SPRINT 2 ==="
analizar_archivos "$HOME"
echo ""
read -p "Presione ENTER para cerrar esta ventana. "
