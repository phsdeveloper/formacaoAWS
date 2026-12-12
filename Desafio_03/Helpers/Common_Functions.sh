#!/usr/bin/env bash

# Cores para feedback visual
VERDE='\033[0;32m'
VERMELHO='\033[0;31m'
CIANO='\033[0;36m'
MAGENTA='\033[1;35m'
RESET='\033[0m'

# Executa um comando ou função em segundo plano exibindo um prefixo + animação de load
# e imprime o status final ([OK] ou [FALHOU]) ao concluir.
#
# **Parâmetros:**
# - `$1`: Prefixo/descrição da etapa exibida no terminal
# - `$@`: Comando ou função a ser executado (com seus argumentos)
#
# **Exemplo:**
# ```bash
# executar_com_load "[PRD] Validando pacote..." validar_pacote || exit 1
# ```
function executar_com_load() {
    local prefixo="$1"
    shift

    #local frames=('⠋' '⠙' '⠹' '⠸' '⠼' '⠴' '⠦' '⠧' '⠇' '⠏')
    #local frames=('|' '/' '-' '\')
    #local frames=('.  ' '.. ' '...' '   ')
    local frames=('[■□□□□]' '[□■□□□]' '[□□■□□]' '[□□□■□]' '[□□□□■]' '[□□□■□]' '[□□■□□]' '[□■□□□]')
    local i=0
    local log_erro
    log_erro=$(mktemp)

    # Oculta o cursor enquanto carrega
    tput civis 2>/dev/null

    # Garante que o cursor volte ao normal se o usuário cancelar com Ctrl+C
    trap 'tput cnorm 2>/dev/null; rm -f "$log_erro"; exit 130' INT TERM

    # Executa o comando em segundo plano redirecionando saídas
    "$@" > /dev/null 2> "$log_erro" &
    local pid=$!

    # Enquanto o processo estiver rodando, anima o spinner após o prefixo com cor de destaque
    while kill -0 "$pid" 2>/dev/null; do
        printf "\r%s ${MAGENTA}%s${RESET} " "$prefixo" "${frames[$i]}"
        i=$(( (i + 1) % ${#frames[@]} ))
        sleep 0.4
    done

    # Captura o código de saída real do processo
    wait "$pid"
    local status=$?

    # Restaura o cursor
    tput cnorm 2>/dev/null
    trap - INT TERM

    # Limpa a linha do spinner e imprime o resultado final
    if [ $status -eq 0 ]; then
        printf "\r\033[K%s ${VERDE}[OK]${RESET}\n" "$prefixo"
    else
        printf "\r\033[K%s ${VERMELHO}[FALHOU - código %d]${RESET}\n" "$prefixo" "$status"
        if [ -s "$log_erro" ]; then
            echo "      ↳ Detalhe: $(cat "$log_erro")"
        fi
    fi

    rm -f "$log_erro"
    return $status
}

Acessar_diretorio_Trabalho() {
    sleep 2
    cd .. || { echo "Falha no cd .." >&2; return 1; }
    cd bia/client || { echo "Falha no cd bia/client" >&2; return 1; }
    pwd
}