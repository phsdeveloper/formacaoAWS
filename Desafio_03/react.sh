# Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/Helpers/load.sh"
. ./variaveis.sh
DIR_ALVO=""

function build (){
cd ..
cd bia/client
npm install --legacy-peer-deps
echo $(pwd)
VITE_API_URL=http://localhost:3001 npm run build
echo "Build concluído"
}

# function build (){
#     echo " ▶ Realizando o build do Projeto"
#     DIR_ALVO=$(Acessar_diretorio_Trabalho)
#     echo "   - Acessando o diretório bia/client: $DIR_ALVO" 
#     executar_com_load "   - executando npm install" install_npm || exit 1
    
#     #Acessar_diretorio_Trabalho
# #    cd .. || { echo "Falha no cd .." >&2; return 1; }
#     #Acessar_diretorio_Trabalho
#     # executar_com_load "   - Acessando o diretório bia/client" Acessar_diretorio_Trabalho
#     #  echo "diretório de trabalho: $DIR_ALVO"
#     #  cd bia/client || { echo "Falha no cd bia/client" >&2; return 1; }
#     #  echo $(pwd)
#     # npm_run_build
#     #executar_com_load "   - executando build do React" npm_run_build || exit 1

#     # executar_com_load "   - executando npm install" install_npm || exit 1

#     #cd ../..
# }


# function install_npm()
# {
#     Acessar_diretorio_Trabalho
#     npm install --legacy-peer-deps
    
# }

# function npm_run_build() {
#     echo " ▶ Executando build do React" 
#     VITE_API_URL=$API_URL npm run build
    
# }

# Acessar_diretorio_Trabalho() {
#     cd .. || { echo "Falha no cd .." >&2; return 1; }
#     cd bia/client || { echo "Falha no cd bia/client" >&2; return 1; }
#     pwd
# }