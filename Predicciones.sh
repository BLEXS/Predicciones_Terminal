#!/bin/bash
# ============================================================
# Script: setup_zsh_pro_blexs.sh
# Autor: BLEXS
# Versión: 2.0 (Professional Edition)
# Sistema: Kali Linux / Debian Based
# Descripción: Automatización de entorno ZSH con FZF, 
#              autosuggestions y completions avanzados.
# ============================================================

# --- 1. Configuración de Seguridad y Entorno ---
set -e  # Detiene el script si ocurre cualquier error
trap 'echo -e "\n${ROJO}❌ [ERROR] El script fue interrumpido o falló.${NC}"; exit 1' ERR SIGINT

# --- Colores y Estilos ---
VERDE='\033[1;32m'
AMARILLO='\033[1;33m'
AZUL='\033[1;34m'
ROJO='\033[1;31m'
CYAN='\033[1;36m'
NC='\033[0m' # No Color

# --- Funciones de Log ---
log_info() { echo -e "${AZUL}[INFO]${NC} $1"; }
log_success() { echo -e "${VERDE}[OK]${NC} $1"; }
log_warn() { echo -e "${AMARILLO}[WARN]${NC} $1"; }

# Banner
echo -e "${CYAN}"
echo "   ___  __    _______  ______"
echo "  / _ )/ /   / __/ \ \/ / __/"
echo " / _  / /___/ _/| | \  /\ \  "
echo "/____/____/___/ |_| /_/___/  "
echo "   TERMINAL INTELLIGENCE     "
echo -e "${NC}"

# --- 2. Verificación de Dependencias ---
log_info "Verificando dependencias del sistema..."

# Verificamos si ZSH está instalado
if ! command -v zsh &> /dev/null; then
    log_warn "ZSH no detectado. Instalando..."
    sudo apt update -qq && sudo apt install zsh -y -qq
else
    log_success "ZSH ya está instalado."
fi

# Instalamos herramientas base (silencioso a menos que falle)
sudo apt update -qq
sudo apt install git fzf bat curl -y -qq
log_success "Dependencias base verificadas (git, fzf, bat, curl)."

# --- 3. Gestión de Plugins (ZSH_CUSTOM) ---
# Detectamos si usa Oh My Zsh o instalación manual
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
PLUGINS_DIR="$ZSH_CUSTOM/plugins"

# Creamos directorio si no existe (aunque OMZ debería tenerlo)
mkdir -p "$PLUGINS_DIR"

instalar_plugin() {
    local nombre="$1"
    local url="$2"
    local destino="$PLUGINS_DIR/$nombre"

    if [ ! -d "$destino" ]; then
        log_info "Descargando plugin: $nombre..."
        git clone --depth 1 "$url" "$destino" -q
    else
        log_info "Actualizando plugin: $nombre..."
        git -C "$destino" pull -q
    fi
}

# Lista de plugins a gestionar
instalar_plugin "zsh-completions" "https://github.com/zsh-users/zsh-completions"
instalar_plugin "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions"
instalar_plugin "zsh-syntax-highlighting" "https://github.com/zsh-users/zsh-syntax-highlighting.git"
instalar_plugin "zsh-history-substring-search" "https://github.com/zsh-users/zsh-history-substring-search"

# --- 4. Backup Inteligente ---
ARCHIVO_ZSHRC="$HOME/.zshrc"
# Solo hacemos backup si el archivo existe
if [ -f "$ARCHIVO_ZSHRC" ]; then
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    cp "$ARCHIVO_ZSHRC" "$ARCHIVO_ZSHRC.bak_$TIMESTAMP"
    log_success "Backup creado en: $ARCHIVO_ZSHRC.bak_$TIMESTAMP"
else
    log_warn "No se encontró .zshrc, se creará uno nuevo."
    touch "$ARCHIVO_ZSHRC"
fi

# --- 5. Inyección de Plugins (Sed Quirúrgico) ---
# Esto busca la línea "plugins=(...)" y la reemplaza por nuestra lista optimizada
log_info "Configurando lista de plugins en .zshrc..."

NUEVOS_PLUGINS="plugins=(git sudo fzf zsh-completions zsh-autosuggestions zsh-history-substring-search zsh-syntax-highlighting)"

# Usamos perl para reemplazo multilinea (más robusto que sed estándar)
# Si existe la línea plugins=, la reemplazamos.
if grep -q "plugins=(" "$ARCHIVO_ZSHRC"; then
    perl -0777 -i -pe "s/plugins=\(([^)]+)\)/$NUEVOS_PLUGINS/g" "$ARCHIVO_ZSHRC"
else
    echo "$NUEVOS_PLUGINS" >> "$ARCHIVO_ZSHRC"
fi

# --- 6. Configuración Externa (Modularidad Profesional) ---
# En lugar de escribir todo en .zshrc, creamos un archivo dedicado.
CONFIG_BLEXS="$HOME/.zsh_blexs_config"

cat << 'EOF' > "$CONFIG_BLEXS"
# ==========================================
# CONFIGURACIÓN INTELIGENTE BLEXS
# Generado automáticamente
# ==========================================

# 1. Estrategia de Predicción (Historial + Archivos locales)
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# 2. Configuración de zsh-completions avanzado
autoload -U compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# 3. FZF (Buscador Difuso)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --inline-info"
export FZF_CTRL_T_COMMAND="find . -type f -not -path '*/.*'"

# 4. Alias útiles generados por el script
alias zshconfig="nano ~/.zshrc"
alias reload="source ~/.zshrc"
alias bat='batcat' # En Kali/Debian bat se llama batcat

EOF

log_success "Configuración modular generada en $CONFIG_BLEXS"

# --- 7. Vincular Configuración ---
# Verificamos si ya está "sourced" para no duplicar líneas
if ! grep -q "source $CONFIG_BLEXS" "$ARCHIVO_ZSHRC"; then
    echo -e "\n# --- CARGAR CONFIGURACIÓN BLEXS ---" >> "$ARCHIVO_ZSHRC"
    echo "if [ -f $CONFIG_BLEXS ]; then source $CONFIG_BLEXS; fi" >> "$ARCHIVO_ZSHRC"
    log_success "Configuración vinculada exitosamente."
else
    log_info "La configuración BLEXS ya estaba vinculada."
fi

# --- 8. Finalización ---
echo -e "\n${VERDE}====================================================="
echo -e "   ✅ INSTALACIÓN COMPLETADA CON ÉXITO"
echo -e "=====================================================${NC}"
echo -e "1. Los plugins están activos."
echo -e "2. FZF está configurado (Ctrl+T / Ctrl+R)."
echo -e "3. Tu configuración personalizada vive en: ${AMARILLO}~/.zsh_blexs_config${NC}"
echo -e "\nPara aplicar cambios ahora mismo, ejecuta:"
echo -e "   ${CYAN}source ~/.zshrc${NC}\n"
