. ./variaveis.sh
source ./react.sh
source ./s3.sh

echo ""
echo "************************************************************************"
echo "* INICIANDO DEPLOY PARA $AMBIENTE do projeto $PROJETO"
echo "************************************************************************"

echo ""


build || exit 1
main_S3 || exit 1
echo ""
echo "************************************************************************"
echo "* DEPLOY FINALIZADO"
echo "************************************************************************"
echo ""