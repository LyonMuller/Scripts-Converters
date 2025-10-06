#!/bin/zsh

# ═══════════════════════════════════════════════════════════════
# Scripts-Converters Installer
# Developed by Lyon Müller
# Website: https://lyon.dev/
# GitHub: @lyonmuller
# 
# Part of Scripts-Converters Collection
# High-performance media conversion and optimization tools
# ═══════════════════════════════════════════════════════════════
#
# Script de Instalação dos Conversores
# Instala todos os conversores de imagem e vídeo no sistema

# Colors
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║              ${MAGENTA}Instalador de Conversores${CYAN}                 ║${NC}"
echo -e "${CYAN}║            ${YELLOW}Imagens WebP/AVIF e Vídeos MP4/WebM${CYAN}           ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if running from the correct directory
if [ ! -f "image-converter" ] || [ ! -f "webp-converter" ]; then
    echo -e "${RED}❌ Erro: Execute este script na pasta Scripts-Converters${NC}"
    echo -e "${YELLOW}cd ~/Desktop/Scripts-Converters && ./install.sh${NC}"
    exit 1
fi

echo -e "${BLUE}Escolha o tipo de instalação:${NC}"
echo ""
echo -e "1) ${GREEN}Instalação local${NC} (~/.local/bin) - Recomendado"
echo -e "2) ${YELLOW}Instalação global${NC} (/usr/local/bin) - Requer sudo"
echo -e "3) ${RED}Cancelar${NC}"
echo ""

while true; do
    echo -n -e "${YELLOW}Escolha (1-3): ${NC}"
    read choice
    
    case $choice in
        1)
            # Local installation
            INSTALL_DIR="$HOME/.local/bin"
            echo ""
            echo -e "${GREEN}📁 Instalação local selecionada${NC}"
            echo -e "${CYAN}Diretório: $INSTALL_DIR${NC}"
            
            # Create directory if it doesn't exist
            mkdir -p "$INSTALL_DIR"
            
            # Add to PATH if not already there
            if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
                echo ""
                echo -e "${YELLOW}⚠️  Adicionando $INSTALL_DIR ao PATH${NC}"
                
                # Add to .zshrc
                if [ ! -f "$HOME/.zshrc" ]; then
                    touch "$HOME/.zshrc"
                fi
                
                if ! grep -q "export PATH=\"\$HOME/.local/bin:\$PATH\"" "$HOME/.zshrc"; then
                    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
                    echo -e "${GREEN}✓ PATH atualizado no .zshrc${NC}"
                    echo -e "${YELLOW}Execute: source ~/.zshrc ou reinicie o terminal${NC}"
                fi
            fi
            break
            ;;
        2)
            # Global installation
            INSTALL_DIR="/usr/local/bin"
            echo ""
            echo -e "${YELLOW}🌍 Instalação global selecionada${NC}"
            echo -e "${CYAN}Diretório: $INSTALL_DIR${NC}"
            echo -e "${RED}Será necessário senha de administrador${NC}"
            NEED_SUDO=true
            break
            ;;
        3)
            echo -e "${RED}❌ Instalação cancelada${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}❌ Opção inválida. Digite 1, 2 ou 3.${NC}"
            ;;
    esac
done

echo ""
echo -e "${BLUE}🔧 Iniciando instalação...${NC}"
echo ""

# List of scripts to install
IMAGE_SCRIPTS=("image-converter" "webp-converter" "webp-quick" "avif-converter" "avif-quick")
VIDEO_SCRIPTS=("mp4-converter" "webm-converter")
FRAME_SCRIPTS=("frame-extractor" "frame-quick")
COMPRESS_SCRIPTS=("image-compressor" "compress-quick")

# Install image converters
echo -e "${MAGENTA}📸 Instalando conversores de imagem...${NC}"
for script in "${IMAGE_SCRIPTS[@]}"; do
    if [ -f "$script" ]; then
        if [ "$NEED_SUDO" = true ]; then
            sudo cp "$script" "$INSTALL_DIR/"
            sudo chmod +x "$INSTALL_DIR/$script"
        else
            cp "$script" "$INSTALL_DIR/"
            chmod +x "$INSTALL_DIR/$script"
        fi
        
        if [ $? -eq 0 ]; then
            echo -e "  ${GREEN}✓${NC} $script"
        else
            echo -e "  ${RED}✗${NC} $script (erro na instalação)"
        fi
    else
        echo -e "  ${YELLOW}↷${NC} $script (não encontrado)"
    fi
done

echo ""

# Install video converters
echo -e "${BLUE}🎬 Instalando conversores de vídeo...${NC}"
for script in "${VIDEO_SCRIPTS[@]}"; do
    if [ -f "$script" ]; then
        if [ "$NEED_SUDO" = true ]; then
            sudo cp "$script" "$INSTALL_DIR/"
            sudo chmod +x "$INSTALL_DIR/$script"
        else
            cp "$script" "$INSTALL_DIR/"
            chmod +x "$INSTALL_DIR/$script"
        fi
        
        if [ $? -eq 0 ]; then
            echo -e "  ${GREEN}✓${NC} $script"
        else
            echo -e "  ${RED}✗${NC} $script (erro na instalação)"
        fi
    else
        echo -e "  ${YELLOW}↷${NC} $script (não encontrado)"
    fi
done

echo ""

# Install frame extractors
echo -e "${PURPLE}📷 Instalando extratores de frame...${NC}"
for script in "${FRAME_SCRIPTS[@]}"; do
    if [ -f "$script" ]; then
        if [ "$NEED_SUDO" = true ]; then
            sudo cp "$script" "$INSTALL_DIR/"
            sudo chmod +x "$INSTALL_DIR/$script"
        else
            cp "$script" "$INSTALL_DIR/"
            chmod +x "$INSTALL_DIR/$script"
        fi
        
        if [ $? -eq 0 ]; then
            echo -e "  ${GREEN}✓${NC} $script"
        else
            echo -e "  ${RED}✗${NC} $script (erro na instalação)"
        fi
    else
        echo -e "  ${YELLOW}↷${NC} $script (não encontrado)"
    fi
done

echo ""

# Install image compressors
echo -e "${MAGENTA}🗃 Instalando compressores de imagem...${NC}"
for script in "${COMPRESS_SCRIPTS[@]}"; do
    if [ -f "$script" ]; then
        if [ "$NEED_SUDO" = true ]; then
            sudo cp "$script" "$INSTALL_DIR/"
            sudo chmod +x "$INSTALL_DIR/$script"
        else
            cp "$script" "$INSTALL_DIR/"
            chmod +x "$INSTALL_DIR/$script"
        fi
        
        if [ $? -eq 0 ]; then
            echo -e "  ${GREEN}✓${NC} $script"
        else
            echo -e "  ${RED}✗${NC} $script (erro na instalação)"
        fi
    else
        echo -e "  ${YELLOW}↷${NC} $script (não encontrado)"
    fi
done

echo ""

# Check dependencies
echo -e "${CYAN}🔍 Verificando dependências...${NC}"

# Check ImageMagick
if command -v magick >/dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} ImageMagick instalado"
    
    # Check AVIF support
    if magick -list format | grep -i avif >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${NC} Suporte AVIF disponível"
    else
        echo -e "  ${YELLOW}⚠${NC} Suporte AVIF não encontrado"
        echo -e "    ${CYAN}Instale: brew install libavif && brew reinstall imagemagick${NC}"
    fi
else
    echo -e "  ${RED}✗${NC} ImageMagick não instalado"
    echo -e "    ${CYAN}Instale: brew install imagemagick${NC}"
fi

# Check FFmpeg
if command -v ffmpeg >/dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} FFmpeg instalado"
else
    echo -e "  ${RED}✗${NC} FFmpeg não instalado"
    echo -e "    ${CYAN}Instale: brew install ffmpeg${NC}"
fi

echo ""

# Test installation
echo -e "${BLUE}🧪 Testando instalação...${NC}"

# Test a few key commands
test_commands=("image-converter" "webp-quick" "mp4-converter")

for cmd in "${test_commands[@]}"; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${NC} $cmd está disponível"
    else
        echo -e "  ${YELLOW}⚠${NC} $cmd não encontrado no PATH"
        if [ "$INSTALL_DIR" = "$HOME/.local/bin" ]; then
            echo -e "    ${CYAN}Execute: source ~/.zshrc${NC}"
        fi
    fi
done

echo ""
echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${GREEN}                INSTALAÇÃO CONCLUÍDA!                  ${CYAN}║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${MAGENTA}📋 Comandos disponíveis:${NC}"
echo ""
echo -e "${BLUE}Conversores de Imagem:${NC}"
echo -e "  ${GREEN}image-converter${NC}   - Menu universal WebP/AVIF"
echo -e "  ${GREEN}webp-converter${NC}    - WebP interativo"
echo -e "  ${GREEN}avif-converter${NC}    - AVIF interativo"
echo -e "  ${GREEN}webp-quick${NC}        - WebP rápido"
echo -e "  ${GREEN}avif-quick${NC}        - AVIF rápido"
echo ""
echo -e "${BLUE}Conversores de Vídeo:${NC}"
echo -e "  ${GREEN}mp4-converter${NC}     - MP4 interativo"
echo -e "  ${GREEN}webm-converter${NC}    - WebM interativo"
echo ""
echo -e "${BLUE}Extratores de Frame:${NC}"
echo -e "  ${GREEN}frame-extractor${NC}   - Frame interativo"
echo -e "  ${GREEN}frame-quick${NC}       - Frame rápido"
echo ""
echo -e "${BLUE}Compressores de Imagem:${NC}"
echo -e "  ${GREEN}image-compressor${NC}  - Compressor interativo"
echo -e "  ${GREEN}compress-quick${NC}    - Compressor rápido"
echo ""

if [ "$INSTALL_DIR" = "$HOME/.local/bin" ]; then
    echo -e "${YELLOW}💡 Para usar os comandos, execute:${NC}"
    echo -e "   ${CYAN}source ~/.zshrc${NC}"
    echo -e "   ${CYAN}ou reinicie o terminal${NC}"
    echo ""
fi

echo -e "${BLUE}📖 Para ajuda detalhada, consulte o README.md${NC}"
echo ""