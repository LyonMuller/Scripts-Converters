# WARP.md

Este arquivo fornece orientação ao WARP (warp.dev) ao trabalhar com código neste repositório.

## Visão Geral do Projeto

Scripts-Converters é uma coleção de utilitários de linha de comando em shell (zsh) para conversão e otimização de mídia, incluindo:

- **Conversores de Imagem**: WebP e AVIF com configurações otimizadas
- **Conversores de Vídeo**: MP4 (H.264/H.265) e WebM (VP9) 
- **Extratores de Frame**: Captura do primeiro frame de vídeos

## Comandos Comumente Usados

### Instalação e Configuração
```bash
# Instalação automática (recomendada)
./install.sh

# Tornar scripts executáveis
chmod +x image-converter webp-converter webp-quick avif-converter avif-quick
chmod +x mp4-converter webm-converter
chmod +x frame-extractor frame-quick

# Verificar dependências
ffmpeg -version        # Para vídeos e frames
magick -version        # Para imagens
```

### Execução dos Scripts

#### Conversores de Imagem
```bash
# Menu universal interativo
./image-converter

# Conversão rápida WebP
./webp-quick [pasta] [qualidade] [largura_max]
./webp-quick ~/Pictures 85 1920

# Conversão rápida AVIF  
./avif-quick [pasta] [qualidade] [largura_max] [velocidade]
./avif-quick ~/Pictures 75 1920 6
```

#### Conversores de Vídeo
```bash
# MP4 interativo (H.264/H.265)
./mp4-converter

# WebM interativo (VP9)
./webm-converter
```

#### Extratores de Frame
```bash
# Frame extractor interativo
./frame-extractor

# Extração rápida de frames
./frame-quick [pasta] [formato] [qualidade] [largura_max]
./frame-quick ~/Videos jpg 95 1920
```

### Testes
```bash
# Testar um script específico
./webp-quick --help
./frame-quick --help

# Testar instalação
command -v webp-quick
command -v frame-extractor
```

## Arquitetura e Estrutura do Código

### Padrões Arquiteturais

Todos os scripts seguem um padrão consistente:

1. **Estrutura Dual**: Cada ferramenta tem versão interativa (`*-converter`) e versão rápida (`*-quick`)
2. **Interface Colorida**: Uso de códigos ANSI para interface visual rica
3. **Validação de Dependências**: Verificação automática de FFmpeg/ImageMagick
4. **Gerenciamento de Erros**: Tratamento robusto com estatísticas detalhadas
5. **Pular Existentes**: Evita reprocessamento de arquivos já convertidos

### Estrutura de Scripts

#### Scripts Interativos (`*-converter`, `frame-extractor`)
- `show_header()` - Cabeçalho visual 
- `check_dependencies()` - Validação de dependências
- `select_directory()` - Seleção de diretório de trabalho
- `configure_settings()` - Menu de configurações
- `main_processing()` - Loop principal de conversão
- `show_statistics()` - Relatório final

#### Scripts Rápidos (`*-quick`)  
- Parâmetros via linha de comando
- Validação de parâmetros
- Processamento direto sem menus
- Estatísticas concisas

### Convenções de Nomenclatura

- Scripts executáveis: sem extensão, hífen separado (`webp-quick`)
- Funções: snake_case (`show_header`)
- Variáveis globais: UPPER_CASE (`WORK_DIR`, `QUALITY`)
- Variáveis locais: lower_case (`filename`, `processed`)

### Dependências Externas

- **ImageMagick**: Conversão de imagens (WebP, AVIF)
- **FFmpeg**: Conversão de vídeos e extração de frames
- **Homebrew**: Gerenciador de pacotes (macOS)

### Estruturas de Dados

#### Formatos Suportados
```bash
# Imagens de entrada
IMAGE_FORMATS=("*.jpg" "*.jpeg" "*.png" "*.tiff" "*.bmp")

# Vídeos de entrada  
VIDEO_FORMATS=("*.mp4" "*.mov" "*.avi" "*.mkv" "*.flv" "*.wmv" "*.webm" "*.m4v")

# Formatos de saída de frame
FRAME_FORMATS=("jpg" "png" "webp")
```

#### Configurações Padrão
```bash
# WebP
DEFAULT_WEBP_QUALITY=85
DEFAULT_WEBP_METHOD=6

# AVIF
DEFAULT_AVIF_QUALITY=75  
DEFAULT_AVIF_SPEED=6

# Frame Extraction
DEFAULT_FRAME_FORMAT="jpg"
DEFAULT_FRAME_QUALITY=95
DEFAULT_MAX_WIDTH=1920
```

### Fluxo de Processamento

1. **Validação**: Verificar dependências e parâmetros
2. **Descoberta**: Encontrar arquivos compatíveis no diretório
3. **Configuração**: Definir parâmetros de conversão
4. **Processamento**: Loop pelos arquivos com tratamento de erro
5. **Estatísticas**: Relatório de sucessos/falhas/economias

### Instalação Global

O `install.sh` oferece duas opções:
1. **Local**: `~/.local/bin` (recomendado, não requer sudo)
2. **Global**: `/usr/local/bin` (requer sudo)

Atualiza automaticamente o `$PATH` no `.zshrc` quando necessário.

## Configurações de Desenvolvimento

### Ambiente Requerido
- **SO**: macOS (testado), Linux (compatível)
- **Shell**: zsh 5.9+ 
- **Terminal**: Suporte a cores ANSI

### Modificações Comuns

#### Alterar Valores Padrão
Edite as variáveis no topo de cada script:
```bash
# Em webp-quick
QUALITY="${2:-85}"    # Alterar valor padrão

# Em frame-quick  
DEFAULT_FORMAT="jpg"  # Alterar formato padrão
```

#### Adicionar Novos Formatos
```bash
# Em find commands, adicionar novos padrões
find . -type f \( -iname "*.jpg" -o -iname "*.novo_formato" \)
```

#### Estender Funcionalidades
Seguir o padrão existente:
1. Adicionar função de configuração
2. Implementar lógica de processamento
3. Atualizar menus e ajuda
4. Incluir no `install.sh`

### Estrutura de Testes

Não há testes automatizados, mas cada script inclui:
- Validação de dependências no início
- Verificação de parâmetros
- Teste de arquivos de exemplo
- Relatórios de erro detalhados

### Padrões de Saída

Todos os scripts criam diretórios de saída padronizados:
- WebP: `webp_output/`
- AVIF: `avif_output/` 
- MP4: `mp4_output/`
- WebM: `webm_output/`
- Frames: `extracted_frames/`

## Integração com Warp

### Comandos de Desenvolvimento Frequentes
```bash
# Testar mudanças em um script
./script-name --help

# Verificar sintaxe zsh
zsh -n script-name

# Tornar executável após edição  
chmod +x script-name

# Testar instalação
./install.sh
```

### Debugging
Scripts incluem saída detalhada e sistema de logs automático:

```bash
# Executar com trace
zsh -x script-name

# Ver comandos FFmpeg/ImageMagick reais
# Remover >/dev/null 2>&1 temporariamente

# Verificar logs de erro
ls *.log                    # Listar logs disponíveis
cat frame_extraction.log    # Ver log do frame extractor
tail -f webp_conversion.log # Acompanhar log em tempo real
```

### Sistema de Logs
Todos os conversores modernos incluem:
- Logs automáticos com timestamp
- Validação de arquivos de entrada
- Registro de comandos executados
- Mensagens de erro detalhadas
- Limpeza automática de logs antigos

### Performance
- Scripts processam um arquivo por vez (single-threaded)
- WebP: ~1s por imagem (1080p)
- AVIF: ~3-10s por imagem (1080p)  
- MP4: 0.5-5x tempo real do vídeo
- Frames: ~0.1s por vídeo