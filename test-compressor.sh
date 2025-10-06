#!/bin/zsh

# ═══════════════════════════════════════════════════════════════
# Test Compressor - Image Compressor Test Script
# Developed by Lyon Müller
# Website: https://lyon.dev/
# GitHub: @lyonmuller
# 
# Part of Scripts-Converters Collection
# High-performance media conversion and optimization tools
# ═══════════════════════════════════════════════════════════════
#
# Test script for image compressors
# Creates test images and runs compression

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║              ${YELLOW}Image Compressor Test Script${CYAN}                 ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╗${NC}"
echo ""

# Check if we have ImageMagick
if ! command -v magick >/dev/null 2>&1; then
    echo -e "${RED}❌ ImageMagick não encontrado. Instale com: brew install imagemagick${NC}"
    exit 1
fi

# Create test directory
TEST_DIR="image_compressor_test"
mkdir -p "$TEST_DIR"
cd "$TEST_DIR"

echo -e "${BLUE}🖼️  Criando imagens de teste...${NC}"

# Create test images in different formats
magick -size 800x600 xc:red "test_red.jpg" 2>/dev/null
echo -e "${GREEN}✓${NC} test_red.jpg criado"

magick -size 640x480 canvas:blue "test_blue.png" 2>/dev/null
echo -e "${GREEN}✓${NC} test_blue.png criado"

magick -size 1200x800 gradient:green-yellow "test_gradient.tiff" 2>/dev/null
echo -e "${GREEN}✓${NC} test_gradient.tiff criado"

# Create a WebP test image
magick -size 600x400 plasma:fractal "test_plasma.webp" 2>/dev/null
echo -e "${GREEN}✓${NC} test_plasma.webp criado"

# Create a BMP test image
magick -size 400x300 xc:purple "test_purple.bmp" 2>/dev/null
echo -e "${GREEN}✓${NC} test_purple.bmp criado"

# Create an image with spaces in name
magick -size 500x400 xc:orange "test image with spaces.jpg" 2>/dev/null
echo -e "${GREEN}✓${NC} test image with spaces.jpg criado"

# Create a fake image file (should be ignored)
echo "This is not an image file" > fake_image.jpg
echo -e "${YELLOW}⚠️${NC} fake_image.jpg criado (arquivo inválido para teste)"

echo ""
echo -e "${BLUE}📋 Arquivos de teste criados:${NC}"
ls -la *.jpg *.png *.tiff *.webp *.bmp 2>/dev/null

echo ""
echo -e "${CYAN}🧪 Testando compress-quick...${NC}"

# Get original sizes
echo -e "${YELLOW}Tamanhos originais:${NC}"
for file in *.jpg *.png *.tiff *.webp *.bmp; do
    if [ -f "$file" ]; then
        size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null)
        if command -v numfmt >/dev/null 2>&1; then
            size_formatted=$(numfmt --to=iec --suffix=B $size 2>/dev/null || echo "${size}B")
            echo "  $file: $size_formatted"
        else
            echo "  $file: ${size}B"
        fi
    fi
done

echo ""
../compress-quick . 80 1200 folder

echo ""
echo -e "${CYAN}📊 Resultados:${NC}"
if [ -d "compressed" ]; then
    echo -e "${GREEN}✅ Pasta compressed criada${NC}"
    echo -e "${BLUE}Imagens comprimidas:${NC}"
    ls -la compressed/
    
    echo ""
    echo -e "${CYAN}📈 Comparação de tamanhos:${NC}"
    
    # Compare original vs compressed sizes
    for original in *.jpg *.png *.tiff *.webp *.bmp; do
        if [ -f "$original" ] && [ -f "compressed/$original" ]; then
            orig_size=$(stat -f%z "$original" 2>/dev/null || stat -c%s "$original" 2>/dev/null)
            comp_size=$(stat -f%z "compressed/$original" 2>/dev/null || stat -c%s "compressed/$original" 2>/dev/null)
            
            if [ $orig_size -gt 0 ]; then
                reduction=$(( (orig_size - comp_size) * 100 / orig_size ))
                if command -v numfmt >/dev/null 2>&1; then
                    orig_formatted=$(numfmt --to=iec --suffix=B $orig_size 2>/dev/null || echo "${orig_size}B")
                    comp_formatted=$(numfmt --to=iec --suffix=B $comp_size 2>/dev/null || echo "${comp_size}B")
                    echo -e "  ${YELLOW}$original:${NC} $orig_formatted → $comp_formatted (${reduction}% redução)"
                else
                    echo -e "  ${YELLOW}$original:${NC} ${orig_size}B → ${comp_size}B (${reduction}% redução)"
                fi
            fi
        fi
    done
    
    echo ""
    echo -e "${CYAN}📋 Log gerado:${NC}"
    if [ -f "image_compression_quick.log" ]; then
        echo -e "${GREEN}✅ Log disponível${NC}"
        echo -e "${YELLOW}Últimas linhas do log:${NC}"
        tail -5 image_compression_quick.log
    else
        echo -e "${RED}❌ Log não encontrado${NC}"
    fi
else
    echo -e "${RED}❌ Pasta compressed não foi criada${NC}"
fi

echo ""
echo -e "${BLUE}🧹 Limpeza (opcional):${NC}"
echo -e "Para remover arquivos de teste: ${CYAN}rm -rf $(pwd)${NC}"
echo ""
echo -e "${GREEN}🎉 Teste concluído!${NC}"