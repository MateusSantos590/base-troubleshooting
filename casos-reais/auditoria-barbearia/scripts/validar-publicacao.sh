#!/usr/bin/env bash
# Trava de publicação: impede subir dados de exemplo ou informação identificável.
#   bash scripts/validar-publicacao.sh
# Termos específicos do cliente (nome do negócio, rua, dono, SSID) vão em .termos-proibidos,
# um por linha. Esse arquivo está no .gitignore e nunca deve ser publicado.
set -uo pipefail
cd "$(dirname "$0")/.."

ALVOS=(site docs README.md)
ERROS=0
falha(){ echo "✗ $1"; ERROS=$((ERROS+1)); }
ok(){ echo "✓ $1"; }
busca(){ grep -rnIE --exclude=validar-publicacao.sh "$1" "${ALVOS[@]}" 2>/dev/null; }

echo "== Dados de exemplo =="
if grep -q "dadosReais: false" site/index.html; then falha "site/index.html ainda com dadosReais: false"; else ok "site marcado como dados reais"; fi
if r=$(busca "Dados de exemplo|dados ilustrativos|exemplos ilustrativos|Seu Nome|seu-perfil"); then falha "marcadores de exemplo encontrados:"; echo "$r" | head -20; else ok "sem marcadores de exemplo"; fi

echo "== Dados técnicos identificáveis =="
# IPs, exceto faixas de documentação/privadas usadas como exemplo de comando
if r=$(busca '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b' | grep -vE '192\.168\.0\.0/24|0\.0\.0\.0|127\.0\.0\.1'); then falha "possíveis IPs:"; echo "$r" | head -10; else ok "sem IPs"; fi
if r=$(busca '\b([0-9A-Fa-f]{2}[:-]){5}[0-9A-Fa-f]{2}\b'); then falha "possíveis endereços MAC:"; echo "$r" | head -10; else ok "sem MACs"; fi

echo "== Dados pessoais / empresa =="
if r=$(busca '\b[0-9]{2}\.?[0-9]{3}\.?[0-9]{3}/?[0-9]{4}-?[0-9]{2}\b'); then falha "possível CNPJ:"; echo "$r"; else ok "sem CNPJ"; fi
if r=$(busca '\b[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}\b'); then falha "possível CPF:"; echo "$r"; else ok "sem CPF"; fi
if r=$(busca '\(?[0-9]{2}\)? ?9?[0-9]{4}-?[0-9]{4}\b' | grep -v 'seed'); then falha "possível telefone:"; echo "$r" | head -10; else ok "sem telefones"; fi
if r=$(busca '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' | grep -v 'noreply@'); then falha "e-mails encontrados (confirme se são seus):"; echo "$r"; else ok "sem e-mails"; fi

echo "== Termos proibidos do cliente =="
if [[ -f .termos-proibidos ]]; then
  while IFS= read -r t; do
    [[ -z "$t" || "$t" == \#* ]] && continue
    if r=$(grep -rniF -- "$t" "${ALVOS[@]}" 2>/dev/null); then falha "termo proibido \"$t\":"; echo "$r" | head -5; fi
  done < .termos-proibidos
  ok "lista .termos-proibidos verificada"
else
  falha "crie .termos-proibidos com nome do negócio, rua, bairro, dono, SSID (um por linha)"
fi

echo "== Imagens com metadados =="
if command -v exiftool >/dev/null; then
  if r=$(exiftool -q -if '$GPSLatitude' -p '$FileName' -r site docs 2>/dev/null); then [[ -n "$r" ]] && { falha "imagens com GPS:"; echo "$r"; } || ok "nenhuma imagem com GPS"; fi
else
  echo "! exiftool não instalado; verifique metadados das imagens manualmente"
fi

echo
if (( ERROS > 0 )); then echo "BLOQUEADO: $ERROS problema(s). Corrija antes de publicar."; exit 1; fi
echo "LIBERADO para publicação. Último passo: mostrar ao cliente e pedir o OK."
