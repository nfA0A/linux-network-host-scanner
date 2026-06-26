#!/bin/bash

REDE_BASE="192.168.0"
IP_INICIAL=1
IP_FINAL=255
ARQUIVO_LOG="descoberta_rede.log"

echo "=== SENTINELA DE DESCOBERTA ATIVADO ==="
echo "Varrendo a sub-rede: ${REDE_BASE}.${REDE_INICIAL} até .${IP_FINAL}"
echo "---------------------------------------------------------------------"

CONTADOR=${IP_INICIAL}

while [ "${CONTADOR}" -le "${IP_FINAL}" ]; do
        IP_ALVO="${REDE_BASE}.${CONTADOR}"
        ping -c 1 -W 0.01 "${IP_ALVO}" > /dev/null 2>&1
        if [ $? -eq 0 ]; then
                DATA_HORA=$(date "+%Y-%m-%d %H:%M:%S")
         
                echo "[ONLINE] -> Host encontrado no IP: ${IP_ALVO}"
                echo "[${DATA_HORA}] ATIVO ONLINE: ${IP_ALVO}" >> "${ARQUIVO_LOG}"
        else
                echo "[OFFLINE] -> ${IP_ALVO}"
        fi
        CONTADOR=$((CONTADOR + 1))
done

echo "--------------------------------------------------------------------"
echo "Varredura de rede concluída com sucesso!"
