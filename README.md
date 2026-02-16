# ⚡ Predicciones - BLEXS ZSH PRO SETUP v2.0

![OS](https://img.shields.io/badge/OS-Kali_Linux_|_Debian-blue?logo=kalilinux)
![Language](https://img.shields.io/badge/Language-Bash-green?logo=gnubash)
![Shell](https://img.shields.io/badge/Shell-ZSH-white?logo=zsh)
![License](https://img.shields.io/badge/License-MIT-yellow)

**Predicciones** es un script profesional diseñado para transformar la terminal ZSH en un entorno de alta productividad. Optimiza la experiencia del usuario mediante la implementación de sugerencias inteligentes, búsqueda difusa y un sistema de autocompletado avanzado.

## 🚀 Funcionalidades Principales

* **Estrategia de Predicción:** Configura sugerencias basadas tanto en el historial de comandos como en archivos locales.
* **Búsqueda Difusa (FZF):** Integración completa para localizar archivos y comandos rápidamente con `Ctrl+T` y `Ctrl+R`.
* **Gestión de Plugins:** Automatiza la instalación y actualización de:
    * `zsh-completions`
    * `zsh-autosuggestions`
    * `zsh-syntax-highlighting`
    * `zsh-history-substring-search`
* **Arquitectura Modular:** Mantiene tu `.zshrc` limpio vinculando un archivo de configuración externo (`.zsh_blexs_config`).
* **Seguridad:** Realiza copias de seguridad automáticas de tus archivos de configuración antes de cualquier modificación.

## 📦 Instalación

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/BLEXS/Predicciones.git](https://github.com/BLEXS/Predicciones.git)
   cd Predicciones
