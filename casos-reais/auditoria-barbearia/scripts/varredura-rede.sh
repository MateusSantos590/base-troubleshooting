#!/usr/bin/env bash
# Descoberta de dispositivos e serviços na rede LOCAL do cliente.
# USO AUTORIZADO APENAS com termo assinado (docs/01). Não use em redes de terceiros.
#
#   bash scripts/varredura-rede.sh 192.168.0.0/24
#
# Etapa 1: descoberta (ping/ARP), não intrusiva.
# Etapa 2: portas mais comuns em pequenos negócios (roteador, DVR, impressora, TV), sem scripts de exploração.
set -euo pipefail

REDE="${1:-}"
if [[ -z "$REDE" ]]; then echo "Uso: $0 <rede/CIDR>  ex.: 192.168.0.0/24"; exit 1; fi
if ! [[ "$REDE" =~ ^(10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[01])\.) ]]; then
  echo "Recusado: $REDE não é uma rede privada. Este script é só para a rede local do cliente."; exit 1
fi
command -v nmap >/dev/null || { echo "Instale o nmap: https://nmap.org/download"; exit 1; }

read -r -p "Você tem autorização por escrito do responsável por esta rede? (sim/não) " ok
[[ "$ok" == "sim" ]] || { echo "Encerrado sem varredura."; exit 1; }

DIR="evidencias/varredura-$(date +%Y%m%d-%H%M)"
mkdir -p "$DIR"

echo "[1/2] Descobrindo dispositivos em $REDE ..."
sudo nmap -sn "$REDE" -oN "$DIR/1-descoberta.txt" -oX "$DIR/1-descoberta.xml" >/dev/null
grep -E "Nmap scan report|MAC Address" "$DIR/1-descoberta.txt" | paste - - 2>/dev/null || true
TOTAL=$(grep -c "Nmap scan report" "$DIR/1-descoberta.txt" || true)
echo "→ $TOTAL dispositivos encontrados."

# Portas: web, telnet, ssh, SMB, RTSP (câmeras), DVRs comuns, impressoras, UPnP
PORTAS="21,22,23,80,443,445,554,1900,5000,8000,8080,8443,9100,34567,37777"
HOSTS=$(grep "Nmap scan report" "$DIR/1-descoberta.txt" | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}')

echo "[2/2] Verificando portas comuns ($PORTAS) ..."
# shellcheck disable=SC2086
sudo nmap -sS -sV --version-light -p "$PORTAS" $HOSTS -oN "$DIR/2-portas.txt" >/dev/null
grep -E "Nmap scan report|open" "$DIR/2-portas.txt" || true

echo
echo "Resultados em $DIR/  (contém IPs e MACs: NÃO publicar)"
echo "Próximo passo: identifique cada dispositivo e preencha modelos/inventario.csv"
