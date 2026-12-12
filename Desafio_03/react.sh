# Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/Helpers/Common_Functions.sh"
. ./variaveis.sh
DIR_ALVO=""

function build2 (){
cd ..
cd bia/client
npm install --legacy-peer-deps
echo $(pwd)
VITE_API_URL=http://localhost:3001 npm run build
echo "Build concluído"
}
###############################################################################
# Meus testes
###############################################################################
function build(){
    echo " ▶ REALIZANDO O BUILD DO PROJETO"
    executar_com_load "    - executando npm install   " install_npm   || exit 1
    executar_com_load "    - executando build do React" npm_run_build || exit 1
    echo "   "
}

function install_npm()
{
    Acessar_diretorio_Trabalho
    npm install --legacy-peer-deps
    
}

function npm_run_build() {
    if [ -z "$API_URL" ]; then
        echo "API_URL não está definido" >&2
        return 1
    fi
    Acessar_diretorio_Trabalho
    VITE_API_URL=$API_URL npm run build
    echo "   Teste"
    
}

