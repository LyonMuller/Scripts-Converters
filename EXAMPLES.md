# 📋 Exemplos de Uso dos Conversores

Este arquivo contém exemplos práticos de como usar todos os scripts de conversão.

## 🖼️ **Conversores de Imagem**

### **Menu Universal**
```bash
# Abre menu interativo para escolher WebP ou AVIF
./image-converter
```

### **WebP - Conversão Rápida**
```bash
# Pasta atual, configurações padrão (qualidade 85, largura 1920px)
./webp-quick

# Pasta específica
./webp-quick ~/Pictures

# Qualidade personalizada
./webp-quick ~/Pictures 90

# Qualidade e largura personalizada
./webp-quick ~/Pictures 95 2560

# Exemplos práticos:
./webp-quick ./ 80 1920          # Qualidade 80, máximo 1920px
./webp-quick ~/Downloads 90      # Alta qualidade para Downloads
./webp-quick ~/Desktop/fotos 70  # Qualidade menor para web
```

### **AVIF - Conversão Rápida**
```bash
# Pasta atual, configurações padrão (qualidade 75, largura 1920px, velocidade 6)
./avif-quick

# Pasta específica
./avif-quick ~/Pictures

# Qualidade personalizada
./avif-quick ~/Pictures 80

# Qualidade, largura e velocidade personalizada
./avif-quick ~/Pictures 80 2560 4

# Exemplos práticos:
./avif-quick ./ 70 1920 6        # Balanceado
./avif-quick ~/Pictures 85 2560 2  # Alta qualidade, lento
./avif-quick ~/Downloads 60 1920 8 # Rápido, menor qualidade
```

### **Conversores Interativos**
```bash
# WebP com menu completo de configurações
./webp-converter

# AVIF com menu completo de configurações  
./avif-converter
```

## 🎬 **Conversores de Vídeo**

### **MP4 - H.264/H.265**
```bash
# Menu interativo completo
./mp4-converter

# Recursos:
# - Escolha de codec (H.264 ou H.265)
# - Configuração CRF (qualidade)
# - Presets de velocidade
# - Seleção de diretório
# - Configurações avançadas
```

### **WebM - VP9**
```bash
# Menu interativo completo
./webm-converter

# Recursos:
# - Codec VP9 otimizado
# - Two-pass encoding
# - Configuração CRF
# - Velocidade de codificação
# - Audio Opus
```

## 🔧 **Instalação e Configuração**

### **Instalação Automática**
```bash
# Na pasta Scripts-Converters
./install.sh

# Opções:
# 1) Instalação local (~/.local/bin) - Recomendado
# 2) Instalação global (/usr/local/bin) - Requer sudo
```

### **Instalação Manual**
```bash
# Tornar executável
chmod +x image-converter webp-converter webp-quick avif-converter avif-quick
chmod +x mp4-converter webm-converter

# Instalar localmente (recomendado)
mkdir -p ~/.local/bin
cp image-converter webp-converter webp-quick avif-converter avif-quick ~/.local/bin/
cp mp4-converter webm-converter ~/.local/bin/

# Adicionar ao PATH (se necessário)
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

## 📊 **Cenários de Uso Comuns**

### **Otimização Web**
```bash
# Para site/blog - máxima compatibilidade
./webp-quick ~/site/images 85 1920

# Para aplicação moderna - máxima compressão
./avif-quick ~/app/assets 75 1920 6
```

### **Redes Sociais**
```bash
# Instagram/Facebook - WebP balanceado
./webp-quick ~/social 80 1080

# Stories - AVIF compacto
./avif-quick ~/stories 70 1080 8
```

### **E-commerce**
```bash
# Produtos - alta qualidade WebP
./webp-quick ~/produtos 90 2048

# Miniaturas - AVIF compacto
./avif-quick ~/thumbs 65 800 6
```

### **Vídeos Web**
```bash
# Para streaming web
./webm-converter
# Configurar: CRF 35, Two-pass Sim, Velocidade 2

# Para dispositivos móveis  
./mp4-converter
# Configurar: H.264, CRF 28, Preset fast
```

## 🎯 **Configurações Recomendadas por Uso**

### **Imagens**

| Uso | Formato | Qualidade | Largura | Observações |
|-----|---------|-----------|---------|-------------|
| **Blog/Site** | WebP | 80-85 | 1920px | Compatibilidade universal |
| **App Moderna** | AVIF | 70-80 | 1920px | Máxima compressão |
| **E-commerce** | WebP | 85-90 | 2048px | Detalhes importantes |
| **Mobile** | AVIF | 65-75 | 1080px | Economia de dados |
| **Thumbnails** | WebP | 70-80 | 400px | Carregamento rápido |

### **Vídeos**

| Uso | Formato | Codec | CRF | Preset | Observações |
|-----|---------|-------|-----|--------|-------------|
| **Web Geral** | MP4 | H.264 | 23-28 | medium | Compatibilidade |
| **Web Moderna** | WebM | VP9 | 30-35 | speed 2 | Melhor compressão |
| **Mobile** | MP4 | H.264 | 28-32 | fast | Rápido decode |
| **Streaming** | WebM | VP9 | 35-40 | speed 4 | Two-pass |
| **Arquivamento** | MP4 | H.265 | 18-23 | slow | Máxima qualidade |

## 🚀 **Comandos Rápidos Favoritos**

### **Conversão Batch Rápida**
```bash
# WebP otimizado para web
./webp-quick ~/projeto/imagens 85 1920

# AVIF máxima compressão
./avif-quick ~/projeto/imagens 75 1920 6

# MP4 universal (depois instalar)
mp4-converter   # usar menu: H.264, CRF 25, medium

# WebM para web moderna (depois instalar)  
webm-converter  # usar menu: CRF 32, Two-pass, speed 2
```

### **Testes de Qualidade**
```bash
# Comparar WebP vs AVIF na mesma imagem
./image-converter  # escolher opção 5 "Comparar Resultados"

# Testar configurações AVIF
./avif-quick teste/ 60 1920 8   # rápido, menor qualidade
./avif-quick teste/ 80 1920 4   # lento, alta qualidade
```

## 📁 **Estrutura de Pastas Sugerida**

```
projeto/
├── originais/          # Imagens originais
├── webp_output/        # WebP otimizadas  
├── avif_output/        # AVIF compactas
└── videos/
    ├── originais/      # Vídeos originais
    ├── mp4_output/     # MP4 compatíveis
    └── webm_output/    # WebM otimizados
```

## 🎛️ **Personalização Avançada**

### **Modificar Defaults nos Scripts**
Você pode editar os scripts para alterar valores padrão:

```bash
# Em webp-quick - linha ~15
QUALITY="${2:-85}"      # Alterar de 85 para sua preferência

# Em avif-quick - linha ~16  
QUALITY="${2:-75}"      # Alterar de 75 para sua preferência
```

### **Criar Aliases Personalizados**
```bash
# No ~/.zshrc
alias webp-blog="webp-quick . 85 1920"
alias avif-mobile="avif-quick . 70 1080 8"  
alias webp-commerce="webp-quick . 90 2048"

# Usar:
webp-blog           # Otimização para blog
avif-mobile         # Otimização mobile
webp-commerce       # Otimização e-commerce
```

---

💡 **Dica**: Sempre teste em uma pasta pequena antes de processar grandes quantidades de arquivos!