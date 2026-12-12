# Descobre o diretório onde o deploy.sh está localizado (funciona mesmo rodando de outra pasta)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/Helpers/Common_Functions.sh"
. ./variaveis.sh

function SyncToS3() {
    if [ -z "$BUCKET_NAME" ]; then
        echo "BUCKET_NAME não definido" >&2
        return 1
    fi
    
    Acessar_diretorio_Trabalho
    if [ ! -d "./build" ]; then
        echo "Pasta build não encontrada no diretório: $(pwd)" >&2
        return 1
    fi

    # echo "Diretório atual: $(pwd)"
    aws s3 sync ./build/ "s3://${BUCKET_NAME}/" --profile "$AWS_PROFILE"
}

# Documentação da função main_S3:
# - Objetivo: Sua função é sincronizar o conteúdo do diretório local ./build/ com a raiz do bucket S3.
# - Pré-requisitos: 
#     - BUCKET_NAME deve estar definido; AWS_PROFILE deve estar configurado;
#     - A pasta build deve existir no diretório de trabalho definido por Acessar_diretorio_Trabalho.
# - Retorno: retorna 1 e envia uma mensagem para stderr quando SyncToS3 falha; caso contrário, retorna o resultado de SyncToS3.
function main_S3() {
    echo " ▶ SYNCRONIZANDO ARQUIVOS COM O S3"
    executar_com_load "    - sincronizando com o S3   " SyncToS3 || exit 1
   
}