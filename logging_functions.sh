#!/bin/zsh

# ═══════════════════════════════════════════════════════════════
# Logging Functions - Centralized Logging System
# Developed by Lyon Müller
# Website: https://lyon.dev/
# GitHub: @lyonmuller
# 
# Part of Scripts-Converters Collection
# High-performance media conversion and optimization tools
# ═══════════════════════════════════════════════════════════════
#
# Logging Functions - Biblioteca de funções de log para conversores
# Source este arquivo em outros scripts: source ./logging_functions.sh

# Colors for logging
LOG_RED='\033[0;31m'
LOG_GREEN='\033[0;32m'
LOG_YELLOW='\033[1;33m'
LOG_BLUE='\033[0;34m'
LOG_CYAN='\033[0;36m'
LOG_NC='\033[0m'

# Initialize log file
init_log() {
    local log_file="$1"
    local script_name="$2"
    local work_dir="$3"
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $script_name started" > "$log_file"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Working directory: $work_dir" >> "$log_file"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] System: $(uname -s) $(uname -r)" >> "$log_file"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] User: $(whoami)" >> "$log_file"
    echo "----------------------------------------" >> "$log_file"
}

# Log message with timestamp
log_message() {
    local log_file="$1"
    local level="$2"
    local message="$3"
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $message" >> "$log_file"
}

# Log info message
log_info() {
    local log_file="$1"
    local message="$2"
    
    log_message "$log_file" "INFO" "$message"
}

# Log success message
log_success() {
    local log_file="$1"
    local message="$2"
    
    log_message "$log_file" "SUCCESS" "$message"
}

# Log warning message
log_warning() {
    local log_file="$1"
    local message="$2"
    
    log_message "$log_file" "WARNING" "$message"
}

# Log error message
log_error() {
    local log_file="$1"
    local message="$2"
    
    log_message "$log_file" "ERROR" "$message"
}

# Log command execution
log_command() {
    local log_file="$1"
    local command="$2"
    local input_file="$3"
    local output_file="$4"
    
    log_info "$log_file" "Executing command: $command"
    log_info "$log_file" "Input file: $input_file"
    log_info "$log_file" "Output file: $output_file"
}

# Log file validation
log_file_validation() {
    local log_file="$1"
    local file_path="$2"
    local file_type="$3"
    local is_valid="$4"
    
    if [ "$is_valid" = "true" ]; then
        log_success "$log_file" "Valid $file_type found: $(basename "$file_path")"
    else
        log_warning "$log_file" "Invalid $file_type skipped: $(basename "$file_path")"
    fi
}

# Log processing result
log_processing_result() {
    local log_file="$1"
    local filename="$2"
    local success="$3"
    local error_msg="$4"
    
    if [ "$success" = "true" ]; then
        log_success "$log_file" "Processed successfully: $filename"
    else
        log_error "$log_file" "Processing failed: $filename"
        if [ -n "$error_msg" ]; then
            log_error "$log_file" "Error details: $error_msg"
        fi
    fi
}

# Log final statistics
log_final_stats() {
    local log_file="$1"
    local script_name="$2"
    local processed="$3"
    local errors="$4"
    local skipped="${5:-0}"
    
    echo "----------------------------------------" >> "$log_file"
    log_info "$log_file" "$script_name completed"
    log_info "$log_file" "Files processed: $processed"
    log_info "$log_file" "Errors encountered: $errors"
    if [ "$skipped" -gt 0 ]; then
        log_info "$log_file" "Files skipped: $skipped"
    fi
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Session ended" >> "$log_file"
}

# Show log file info to user
show_log_info() {
    local log_file="$1"
    local errors="$2"
    
    if [ "$errors" -gt 0 ]; then
        echo -e "${LOG_BLUE}📋 Log de erros disponível:${LOG_NC} $log_file"
    else
        echo -e "${LOG_CYAN}📋 Log completo salvo em:${LOG_NC} $log_file"
    fi
}

# Validate dependencies with logging
validate_dependency_with_log() {
    local log_file="$1"
    local dependency="$2"
    local install_command="$3"
    
    if command -v "$dependency" >/dev/null 2>&1; then
        log_success "$log_file" "Dependency available: $dependency"
        return 0
    else
        log_error "$log_file" "Missing dependency: $dependency"
        log_info "$log_file" "Install with: $install_command"
        return 1
    fi
}

# Clean old log files (keep last 10)
cleanup_old_logs() {
    local log_dir="$1"
    local log_pattern="$2"
    
    if [ -d "$log_dir" ]; then
        # Keep only the 10 most recent log files
        ls -t "$log_dir"/$log_pattern*.log 2>/dev/null | tail -n +11 | xargs -r rm -f
    fi
}