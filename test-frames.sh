#!/bin/zsh

# ═══════════════════════════════════════════════════════════════
# Test Frames - Frame Extractor Test Script
# Developed by Lyon Müller
# Website: https://lyon.dev/
# GitHub: @lyonmuller
# 
# Part of Scripts-Converters Collection
# High-performance media conversion and optimization tools
# ═══════════════════════════════════════════════════════════════
#
# Test script for frame extractors
# Creates test videos and extracts frames

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║              ${YELLOW}Frame Extractors Test Script${CYAN}                ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Check if we have FFmpeg
if ! command -v ffmpeg >/dev/null 2>&1; then
    echo -e "${RED}❌ FFmpeg não encontrado. Instale com: brew install ffmpeg${NC}"
    exit 1
fi

# Create test directory
TEST_DIR="frame_extractor_test"
mkdir -p "$TEST_DIR"
cd "$TEST_DIR"

echo -e "${BLUE}🎬 Criando vídeos de teste...${NC}"

# Create test video 1 (simple colored squares)
ffmpeg -f lavfi -i testsrc=duration=2:size=640x480:rate=1 -c:v libx264 test_video_1.mp4 -y >/dev/null 2>&1
echo -e "${GREEN}✓${NC} test_video_1.mp4 criado"

# Create test video 2 (different format)
ffmpeg -f lavfi -i "color=red:size=320x240:duration=1" -c:v libx264 test_video_2.mov -y >/dev/null 2>&1
echo -e "${GREEN}✓${NC} test_video_2.mov criado"

# Create test video 3 (WebM format)
ffmpeg -f lavfi -i "color=blue:size=800x600:duration=1.5" -c:v libvpx test_video_3.webm -y >/dev/null 2>&1
echo -e "${GREEN}✓${NC} test_video_3.webm criado"

# Create test video 4 (filename with spaces)
ffmpeg -f lavfi -i "color=green:size=640x480:duration=1" -c:v libx264 "test video with spaces.mp4" -y >/dev/null 2>&1
echo -e "${GREEN}✓${NC} test video with spaces.mp4 criado"

# Create a fake video file (should be ignored)
echo "This is not a video file" > fake_video.mp4
echo -e "${YELLOW}⚠️${NC} fake_video.mp4 criado (arquivo inválido para teste)"

echo ""
echo -e "${BLUE}📋 Arquivos de teste criados:${NC}"
ls -la *.mp4 *.mov *.webm 2>/dev/null
echo -e "${BLUE}Arquivo com espaços:${NC} $(ls -la *\ *.mp4 2>/dev/null | tail -1)"

echo ""
echo -e "${CYAN}🧪 Testando frame-quick...${NC}"
../frame-quick . jpg 90 800

echo ""
echo -e "${CYAN}📊 Resultados:${NC}"
if [ -d "extracted_frames" ]; then
    echo -e "${GREEN}✅ Pasta extracted_frames criada${NC}"
    echo -e "${BLUE}Frames extraídos:${NC}"
    ls -la extracted_frames/
    
    echo ""
    echo -e "${CYAN}📋 Log gerado:${NC}"
    if [ -f "frame_extraction_quick.log" ]; then
        echo -e "${GREEN}✅ Log disponível${NC}"
        echo -e "${YELLOW}Últimas linhas do log:${NC}"
        tail -5 frame_extraction_quick.log
    else
        echo -e "${RED}❌ Log não encontrado${NC}"
    fi
else
    echo -e "${RED}❌ Pasta extracted_frames não foi criada${NC}"
fi

echo ""
echo -e "${BLUE}🧹 Limpeza (opcional):${NC}"
echo -e "Para remover arquivos de teste: ${CYAN}rm -rf $(pwd)${NC}"
echo ""
echo -e "${GREEN}🎉 Teste concluído!${NC}"