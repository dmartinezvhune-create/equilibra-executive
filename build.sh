#!/bin/bash
# uso: bash build.sh <fuente.html> <contraseña>  -> genera index.html y fuente.enc
set -e
SRC="$1"; PW="$2"; DIR="$(cd "$(dirname "$0")" && pwd)"
W=$(mktemp -d); cp "$SRC" "$W/src.html"; cd "$W"
npx -y staticrypt@3 src.html -p "$PW" --short --remember false -d out --template-title "Equilibra Executive · Informe ejecutivo" --template-instructions "Documento confidencial. Introduce la contraseña que te ha enviado Closer Search." --template-button "Entrar" --template-placeholder "Contraseña" --template-color-primary "#C9A84C" --template-color-secondary "#060606" >/dev/null
python3 - "$W/out/src.html" "$DIR/index.html" <<'P'
import sys;s=open(sys.argv[1]).read()
head='<meta name="robots" content="noindex,nofollow,noarchive"><meta name="referrer" content="no-referrer"><script>if(window.top!==window.self){try{window.top.location=window.self.location}catch(e){document.documentElement.innerHTML=""}}</script>'
s=s.replace('<head>','<head>'+head,1);open(sys.argv[2],'w').write(s)
P
openssl enc -aes-256-cbc -pbkdf2 -iter 200000 -salt -in "$W/src.html" -out "$DIR/fuente.enc" -pass pass:"$PW"
rm -rf "$W"; echo "index.html y fuente.enc generados"
