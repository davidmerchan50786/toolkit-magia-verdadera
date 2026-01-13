#!/bin/bash
if [[ ! -d /.snapshots ]]; then echo "Este sistema no tiene snapshots."; exit 1; fi
archivo="$1"; [[ -z "$archivo" ]] && { echo "Uso: $0 /ruta"; exit 1; }
find /.snapshots -name "$(basename "$archivo")" -exec ls -lh {} \; 2>/dev/null | while read l; do
  echo "$l"; read -p "Restaurar? (s/N): " r; [[ "$r" == "s" ]] && { cp $(echo "$l" | awk '{print $9}') "$archivo"; echo "Restaurado."; exit 0; }
done
echo "No hay versiones."
