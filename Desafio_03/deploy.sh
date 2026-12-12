. ./variaveis.sh
source ./react.sh
source ./s3.sh

echo ""
echo "************************************************************************"
echo "* INICIANDO DEPLOY PARA $AMBIENTE do projeto $PROJETO"
echo "************************************************************************"

# if [ "$API_URL" == "" ]; then
#     echo "  - URL da API não definida, abortando deploy."
#     exit 1
# fi
echo ""

# # Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
# SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# source "$SCRIPT_DIR/Helpers/load.sh"


build || exit 1
main_S3 || exit 1
echo ""
echo "************************************************************************"
echo "* DEPLOY FINALIZADO"
echo "************************************************************************"
echo ""