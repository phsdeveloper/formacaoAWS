# Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo " - Script directory: $SCRIPT_DIR"
source "$SCRIPT_DIR/Helpers/load.sh"
