#!/bin/bash

# Cores para o terminal
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Banner
echo -e "${YELLOW}"
echo "   _  __    __  ___"
echo "  / |/ /__ / /_/ _/___ _____"
echo " /    / -_) __/ _/ -_) __(_-<"
echo "/_/|_/\__/\__/_/ \__/_/ /___/"
echo -e "${NC}"
echo "Nmap Tool for Termux/Kali"
echo ""

# Função principal
main() {
    echo -e "${GREEN}[*] Escolha uma opção:${NC}"
    echo "1) Scan rápido (Ping + Portas comuns)"
    echo "2) Scan completo (Todas portas)"
    echo "3) Scan de serviços/versões"
    echo "4) Scan de vulnerabilidades"
    echo "5) Scan personalizado"
    echo ""
    read -p "Opção: " option

    read -p "Digite o alvo (IP ou URL): " target

    case $option in
        1)
            echo -e "${GREEN}[*] Executando scan rápido...${NC}"
            nmap -T4 -F $target
            ;;
        2)
            echo -e "${GREEN}[*] Executando scan completo...${NC}"
            nmap -T4 -p- $target
            ;;
        3)
            echo -e "${GREEN}[*] Detectando serviços/versões...${NC}"
            nmap -T4 -sV $target
            ;;
        4)
            echo -e "${GREEN}[*] Verificando vulnerabilidades...${NC}"
            nmap -T4 --script vuln $target
            ;;
        5)
            read -p "Digite os parâmetros adicionais do Nmap: " params
            echo -e "${GREEN}[*] Executando scan personalizado...${NC}"
            nmap $params $target
            ;;
        *)
            echo -e "${RED}[!] Opção inválida!${NC}"
            ;;
    esac
}

# Verifica se o Nmap está instalado
if ! command -v nmap &> /dev/null
then
    echo -e "${RED}[!] Nmap não encontrado!${NC}"
    echo "Instale com:"
    echo "  Kali Linux: já instalado"
    echo "  Termux: pkg install nmap"
    exit 1
fi

main