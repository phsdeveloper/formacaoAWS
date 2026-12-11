. ./variaveis.sh
echo ""
echo " - INICIANDO DEPLOY PARA $AMBIENTE do projeto $PROJETO"

if [ "$AMBIENTE" == "PRD" ]; then
    echo "  - Deploying to production"
elif [ "$AMBIENTE" == "HOM" ]; then
    echo "    - Deploying to homologation"
else
    echo "    - O ambiente especificado é inválido"
    exit 1
fi
echo ""

# Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/Helpers/load.sh"


# Funções que representam as etapas demoradas do deploy
function validar_pacote() {
    sleep 5
    return 0
}

function subir_aplicacao_prd() {
    sleep 5
    return 0
}

function subir_aplicacao_hom() {
    sleep 5
    return 0
}

function reiniciar_servicos() {
    sleep 5
    echo " - Reiniciando serviços..." 
    echo " - Reiniciando serviços 2..."
    echo " - Reiniciando serviços 3..." >&2
    return 1
}

echo ""
echo " - INICIANDO DEPLOY PARA $AMBIENTE"

if [ "$AMBIENTE" == "PRD" ]; then
    echo " - Deploying to production"
    executar_com_load "  [PRD] Validando pacote..." validar_pacote || exit 1
    executar_com_load "  [PRD] Enviando artefatos..." subir_aplicacao_prd || exit 1
    executar_com_load "  [PRD] Reiniciando serviço..." reiniciar_servicos || exit 1

elif [ "$AMBIENTE" == "HOM" ]; then
    echo " - Deploying to homologation"
    executar_com_load "  [HOM] Validando pacote..." validar_pacote || exit 1
    executar_com_load "  [HOM] Enviando artefatos..." subir_aplicacao_hom || exit 1
    executar_com_load "  [HOM] Reiniciando serviço..." reiniciar_servicos || exit 1

else
    echo " - O ambiente especificado é inválido"
    exit 1
fi

echo ""
echo " - DEPLOY FINALIZADO COM SUCESSO!"