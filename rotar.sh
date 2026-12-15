#!/bin/bash
# uso: bash rotar.sh <contraseña actual>  -> descifra la fuente, crea contraseña nueva, regenera index.html y fuente.enc e imprime la nueva
set -e
OLD="$1"; DIR="$(cd "$(dirname "$0")" && pwd)"; T=$(mktemp -d)
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in "$DIR/fuente.enc" -out "$T/fuente.html" -pass pass:"$OLD"
NEW="Equilibra-$(python3 -c 'import secrets;print(secrets.randbelow(9000)+1000)')$(python3 -c 'import secrets,string;print("".join(secrets.choice("ABCDEFGHJKLMNPQRSTUVWXYZ") for _ in range(2)))')"
bash "$DIR/build.sh" "$T/fuente.html" "$NEW" >/dev/null
rm -rf "$T"; echo "NUEVA=$NEW"
