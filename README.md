# 🔄 Scripts de Conversores - Imagens e Vídeos

Esta pasta contém todos os scripts de conversão de imagens e vídeos desenvolvidos, com interfaces interativas e versões rápidas para linha de comando.

## 📁 **Scripts Incluídos**

### 🖼️ **Conversores de Imagem**

#### Scripts Principais:
- **`image-converter`** - Menu universal para escolher entre WebP e AVIF
- **`webp-converter`** - Conversor WebP interativo com todas as configurações
- **`avif-converter`** - Conversor AVIF interativo com todas as configurações

#### Scripts Rápidos:
- **`webp-quick`** - WebP via linha de comando
- **`avif-quick`** - AVIF via linha de comando

### 🎦 **Conversores de Vídeo**

#### Scripts Principais:
- **`mp4-converter`** - Conversor MP4 interativo (H.264/H.265)
- **`webm-converter`** - Conversor WebM interativo (VP9)

### 📷 **Extratores de Frame**

#### Scripts Principais:
- **`frame-extractor`** - Extrator de frames interativo com todas as configurações

#### Scripts Rápidos:
- **`frame-quick`** - Extração de frames via linha de comando

---

## 🚀 **Como Usar**

### **Conversores de Imagem**

#### Menu Universal:
```bash
./image-converter
```

#### WebP Rápido:
```bash
./webp-quick [pasta] [qualidade] [largura_max]

# Exemplos:
./webp-quick                    # Pasta atual, configurações padrão
./webp-quick ~/Pictures         # Pasta específica
./webp-quick ~/Pictures 90      # Com qualidade 90
./webp-quick ~/Pictures 90 2560 # Qualidade 90, largura 2560px
```

#### AVIF Rápido:
```bash
./avif-quick [pasta] [qualidade] [largura_max] [velocidade]

# Exemplos:
./avif-quick                      # Pasta atual, configurações padrão
./avif-quick ~/Pictures           # Pasta específica  
./avif-quick ~/Pictures 80        # Com qualidade 80
./avif-quick ~/Pictures 80 2560 4 # Qualidade 80, largura 2560px, velocidade 4
```

### **Conversores de Vídeo**

#### MP4 Interativo:
```bash
./mp4-converter
```

#### WebM Interativo:
```bash
./webm-converter
```

### **Extratores de Frame**

#### Frame Interativo:
```bash
./frame-extractor
```

#### Frame Rápido:
```bash
./frame-quick [pasta] [formato] [qualidade] [largura_max]

# Exemplos:
./frame-quick                        # Pasta atual, JPG, qualidade 95, 1920px
./frame-quick ~/Videos               # Pasta específica
./frame-quick ~/Videos png           # Formato PNG
./frame-quick ~/Videos jpg 90 2560   # JPG 90, largura 2560px
./frame-quick ~/Videos webp 85 original  # WebP sem redimensionar
```

---

## ⚙️ **Instalação Global**

Para usar os scripts de qualquer lugar do sistema:

### **Imagens:**
```bash
# Tornar executável
chmod +x image-converter webp-converter webp-quick avif-converter avif-quick

# Copiar para o PATH
sudo cp image-converter webp-converter webp-quick avif-converter avif-quick /usr/local/bin/

# Ou criar pasta local (recomendado)
mkdir -p ~/.local/bin
cp image-converter webp-converter webp-quick avif-converter avif-quick ~/.local/bin/
```

### **Vídeos:**
```bash
# Tornar executável
chmod +x mp4-converter webm-converter

# Copiar para o PATH
sudo cp mp4-converter webm-converter /usr/local/bin/
```

### **Extratores de Frame:**
```bash
# Tornar executável
chmod +x frame-extractor frame-quick

# Copiar para o PATH
sudo cp frame-extractor frame-quick /usr/local/bin/

# Ou criar pasta local (recomendado)
mkdir -p ~/.local/bin
cp frame-extractor frame-quick ~/.local/bin/
```

---

## 📋 **Dependências**

### **Para Conversores de Imagem:**
```bash
# ImageMagick com suporte WebP e AVIF
brew install imagemagick libwebp libavif

# Reinstalar ImageMagick se necessário
brew reinstall imagemagick
```

### **Para Conversores de Vídeo e Extratores de Frame:**
```bash
# FFmpeg
brew install ffmpeg
```

---

## 🔍 **Sistema de Logs**

Todos os conversores agora incluem sistema de logs detalhado:

### **Logs Automáticos:**
- **Frame Extractor**: `frame_extraction.log`
- **Frame Quick**: `frame_extraction_quick.log`
- **WebP V2**: `webp_conversion_v2.log`

### **Informações Registradas:**
- ✅ Timestamp de todas as operações
- ✅ Validação de arquivos de entrada
- ✅ Comandos executados (FFmpeg/ImageMagick)
- ✅ Erros detalhados com mensagens
- ✅ Estatísticas de processamento
- ✅ Limpeza automática de logs antigos

### **Biblioteca de Logs:**
- **`logging_functions.sh`** - Funções reutilizáveis de log
- Pode ser integrada em outros conversores
- Padronização de formato e níveis de log

---

## 🎯 **Recursos e Funcionalidades**

### **Conversores de Imagem:**

#### **Formatos Suportados:**
- **Entrada**: JPG, JPEG, PNG, TIFF, BMP, WebP (para AVIF)
- **Saída**: WebP, AVIF

#### **Recursos:**
- ✅ Redimensionamento inteligente
- ✅ Compressão otimizada
- ✅ Preservação de qualidade
- ✅ Busca recursiva em subdiretórios
- ✅ Estatísticas detalhadas de compressão
- ✅ Interface colorida e intuitiva
- ✅ Pular arquivos existentes
- ✅ Comparação WebP vs AVIF

### **Conversores de Vídeo:**

#### **Formatos Suportados:**
- **Entrada**: AVI, MOV, MKV, FLV, WMV, MP4, M4V, WebM
- **Saída**: MP4 (H.264/H.265), WebM (VP9)

#### **Recursos:**
- ✅ Codecs múltiplos (H.264, H.265, VP9)
- ✅ Qualidade CRF configurável
- ✅ Redimensionamento por largura máxima
- ✅ Two-pass encoding (WebM)
- ✅ Presets de velocidade
- ✅ Estatísticas de compressão
- ✅ Interface colorida e intuitiva

### **Extratores de Frame:**

#### **Formatos Suportados:**
- **Entrada**: MP4, MOV, AVI, MKV, FLV, WMV, WebM, M4V
- **Saída**: JPG, PNG, WebP

#### **Recursos:**
- ✅ Extração do primeiro frame
- ✅ Múltiplos formatos de saída
- ✅ Redimensionamento automático
- ✅ Qualidade configurável
- ✅ Processamento em lote
- ✅ Interface colorida e intuitiva
- ✅ Pular arquivos existentes
- ✅ Validação de vídeos com FFprobe
- ✅ Sistema de logs detalhado
- ✅ Tratamento robusto de erros

---

## 📊 **Comparação de Formatos**

### **Imagens:**
| Formato | Compressão vs JPEG | Suporte Browsers | Velocidade |
|---------|-------------------|------------------|------------|
| **WebP** | 25-50% menor | Universal moderno | Rápida |
| **AVIF** | 50% menor | Chrome 85+, FF 93+, Safari 16+ | Lenta |

### **Vídeos:**
| Formato | Codec | Compressão | Compatibilidade |
|---------|--------|------------|-----------------|
| **MP4** | H.264/H.265 | Boa | Universal |
| **WebM** | VP9 | Superior | Navegadores modernos |

---

## 🛠️ **Configurações Recomendadas**

### **WebP:**
- **Qualidade**: 80-95 (uso geral)
- **Método**: 6 (balanço ideal)

### **AVIF:**
- **Qualidade**: 60-85 (valores menores que WebP)
- **Velocidade**: 4-8 (balanço tempo/qualidade)

### **MP4:**
- **CRF**: 18-28 (menor = melhor)
- **Preset**: medium/fast

### **WebM:**
- **CRF**: 30-40 (VP9)
- **Velocidade**: 2 (recomendado)
- **Two-pass**: Sim (melhor qualidade)

### **Extratores de Frame:**
- **JPG**: Qualidade 85-95 (balanço tamanho/qualidade)
- **PNG**: Sem perda, maior tamanho
- **WebP**: Qualidade 80-95 (compacto, moderno)
- **Resolução**: 1920px (Full HD padrão)

---

## 📝 **Logs e Troubleshooting**

### **Problemas Comuns:**

#### **ImageMagick sem suporte AVIF:**
```bash
brew install libavif
brew reinstall imagemagick
```

#### **FFmpeg não encontrado:**
```bash
brew install ffmpeg
```

#### **Permissões de execução:**
```bash
chmod +x nome-do-script
```

---

## 📈 **Estatísticas Típicas**

### **Compressão de Imagens:**
- **WebP**: 25-50% de redução vs JPEG
- **AVIF**: 50-70% de redução vs JPEG
- **Tempo**: WebP ~1s/imagem, AVIF ~3-10s/imagem

### **Compressão de Vídeos:**
- **MP4 H.264**: 30-70% de redução
- **MP4 H.265**: 40-80% de redução  
- **WebM VP9**: 10-30% melhor que H.264
- **Tempo**: 0.5-5x tempo real dependendo das configurações

---

## 🤝 **Contribuições**

Scripts desenvolvidos para otimização de mídia com foco em:
- Interface amigável
- Máxima compatibilidade
- Compressão otimizada
- Facilidade de uso

**Ambiente testado**: macOS com zsh 5.9

---

## 📄 **Licença**

Scripts de uso livre para projetos pessoais e comerciais.