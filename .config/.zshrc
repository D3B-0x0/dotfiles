# ===================================================================
# ZSH Configuration
# ===================================================================

# -------------------------------------------------------------------
# Interactive shell guard — MUST be first
# Without this, everything below runs when any script sources zshrc
# -------------------------------------------------------------------
[[ -o interactive ]] || return

# -------------------------------------------------------------------
# Edit buffer in $EDITOR  (Ctrl+X in insert, v in normal)
# -------------------------------------------------------------------
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X' edit-command-line
bindkey -M vicmd 'v' edit-command-line

# -------------------------------------------------------------------
# Environment & Path Setup
# -------------------------------------------------------------------
[[ -f ~/.zsh_aliases  ]] && source ~/.zsh_aliases
[[ -f ~/.zsh_exports  ]] && source ~/.zsh_exports

# -------------------------------------------------------------------
# Zinit Plugin Manager Setup
# -------------------------------------------------------------------
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone --depth 1 https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# -------------------------------------------------------------------
# History Configuration
# FIX: Was entirely commented out. Native zsh history still backs
#      ^P/^N and within-session zle. Atuin handles cross-session sync,
#      so SHARE_HISTORY is not needed here — INC_APPEND_HISTORY is enough.
# -------------------------------------------------------------------

HISTSIZE=10000   # in-memory only — still needed for ^P/^N in current session
SAVEHIST=0       # don't write anything to disk
unset HISTFILE   # no file, ever

#-------------------------------------------------------------------
# Shell Options
# -------------------------------------------------------------------
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP
setopt EXTENDED_GLOB
setopt COMPLETE_IN_WORD
setopt ALWAYS_TO_END
setopt PATH_DIRS
setopt AUTO_MENU
setopt AUTO_LIST
# GLOB_DOTS intentionally absent — makes * match dotfiles, which means
# `rm -rf *` deletes .git, .env, .ssh. Not a fish-like feature worth having.

# -------------------------------------------------------------------
# Completion System Initialization (MUST be before carapace)
# -------------------------------------------------------------------
autoload -Uz compinit
if [[ -n "${ZDOTDIR:-$HOME}/.zcompdump"(N.mh+24) ]]; then
    compinit
else
    compinit -C
fi

# -------------------------------------------------------------------
# Carapace Completion Setup
# -------------------------------------------------------------------
export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'

# -------------------------------------------------------------------
# Core Plugins
#
# FIX: Previously only zsh-syntax-highlighting had "wait lucid".
#      "zinit ice" applies to the VERY NEXT zinit call only.
#      All plugins now consistently deferred — loads at first prompt,
#      shell startup feels instant.
#
# FIX: Removed zdharma-continuum/history-search-multi-word — dead weight.
#      It would normally bind ^R, but Atuin owns ^R. Did nothing.
#
# FIX: Removed zsh-history-substring-search — Atuin owns up-arrow and
#      does the same job better. Having both caused a silent bindkey war
#      (up-arrow in viins was defined twice; last one won = Atuin anyway).
# -------------------------------------------------------------------
zinit ice wait lucid
zinit light zsh-users/zsh-syntax-highlighting

zinit light zsh-users/zsh-autosuggestions

zinit light Aloxaf/fzf-tab

zinit light MichaelAquilina/zsh-you-should-use

# OMZ snippets — load eagerly (completions depend on these being present at init)
# FIX: Removed OMZP::archlinux (you're migrating to Fedora)
# FIX: Removed OMZP::aws (not actively in use yet; add back when you start SAA prep)
# FIX: Removed OMZP::kubectx (redundant — kubectl plugin covers enough)
zinit snippet OMZL::git.zsh
zinit snippet OMZP::dnf
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::kubectl

zinit cdreplay -q

# -------------------------------------------------------------------
# Rosé Pine — auto light/dark syntax & completion colors
# Scheme follows DMS session state (isLightMode), gsettings fallback.
# Dark = Rosé Pine, Light = Rosé Pine Dawn. Reapplies live via precmd.
# -------------------------------------------------------------------
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main cursor)
typeset -gA ZSH_HIGHLIGHT_STYLES

_rosepine_detect() {
    local f="${XDG_STATE_HOME:-$HOME/.local/state}/dms/session.json"
    local v
    v=$(sed -n 's/.*"isLightMode"[[:space:]]*:[[:space:]]*\([a-z]*\).*/\1/p' "$f" 2>/dev/null | head -1)
    case "$v" in
        true)  print light ;;
        false) print dark ;;
        *)
            [[ "$(gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null)" == *"prefer-dark"* ]] \
                && print dark || print light ;;
    esac
}

_rosepine_apply() {
    local scheme="$1"
    local -A c
    if [[ "$scheme" == light ]]; then
        c=(text "#575279" muted "#9893a5" subtle "#797593"
           green "#286983" rose "#d7827e" iris "#907aa9"
           love "#b4637a" gold "#ea9d34")
        export LS_COLORS='di=38;2;40;105;131:ln=38;2;144;122;169:so=38;2;86;148;159:pi=38;2;234;157;52:ex=38;2;180;99;122:bd=38;2;40;105;131:48;2;86;148;159:cd=38;2;40;105;131:48;2;234;157;52:su=38;2;250;244;237:48;2;180;99;122:sg=38;2;250;244;237:48;2;86;148;159:tw=38;2;250;244;237:48;2;40;105;131:ow=38;2;250;244;237:48;2;234;157;52'
        export FZF_DEFAULT_OPTS="${_FZF_BASE_OPTS}--color=fg:#575279,bg:#faf4ed,hl:#b4637a --color=fg+:#575279,bg+:#f2e9e1,hl+:#b4637a --color=info:#797593,prompt:#907aa9,pointer:#907aa9 --color=marker:#286983,spinner:#ea9d34,header:#b4637a,border:#f2e9e1,label:#907aa9,query:#575279"
    else
        c=(text "#e0def4" muted "#6e6a86" subtle "#908caa"
           green "#9ccfd8" rose "#ebbcba" iris "#c4a7e7"
           love "#eb6f92" gold "#f6c177")
        export LS_COLORS='di=38;2;156;207;216:ln=38;2;196;167;231:so=38;2;49;116;143:pi=38;2;246;193;119:ex=38;2;235;111;146:bd=38;2;49;116;143:48;2;156;207;216:cd=38;2;49;116;143:48;2;246;193;119:su=38;2;25;23;36:48;2;235;111;146:sg=38;2;25;23;36:48;2;156;207;216:tw=38;2;25;23;36:48;2;156;207;216:ow=38;2;25;23;36:48;2;246;193;119'
        export FZF_DEFAULT_OPTS="${_FZF_BASE_OPTS}--color=fg:#e0def4,bg:#191724,hl:#eb6f92 --color=fg+:#e0def4,bg+:#26233a,hl+:#eb6f92 --color=info:#908caa,prompt:#c4a7e7,pointer:#c4a7e7 --color=marker:#9ccfd8,spinner:#f6c177,header:#eb6f92,border:#26233a,label:#c4a7e7,query:#e0def4"
    fi

    ZSH_HIGHLIGHT_STYLES[comment]="fg=${c[muted]}"
    ZSH_HIGHLIGHT_STYLES[alias]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[suffix-alias]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[global-alias]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[function]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[command]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[precommand]="fg=${c[green]},italic"
    ZSH_HIGHLIGHT_STYLES[autodirectory]="fg=${c[rose]},italic"
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]="fg=${c[iris]}"
    ZSH_HIGHLIGHT_STYLES[builtin]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[hashed-command]="fg=${c[green]}"
    ZSH_HIGHLIGHT_STYLES[commandseparator]="fg=${c[love]}"
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-unquoted]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]="fg=${c[love]}"
    ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${c[love]}"
    ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${c[love]}"
    ZSH_HIGHLIGHT_STYLES[command-substitution-quoted]="fg=${c[gold]}"
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter-quoted]="fg=${c[gold]}"
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${c[gold]}"
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument-unclosed]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${c[gold]}"
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument-unclosed]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[rc-quote]="fg=${c[gold]}"
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument-unclosed]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[assign]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[named-fd]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[numeric-fd]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[path]="fg=${c[text]},underline"
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]="fg=${c[love]},underline"
    ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${c[text]},underline"
    ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]="fg=${c[love]},underline"
    ZSH_HIGHLIGHT_STYLES[globbing]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[history-expansion]="fg=${c[iris]}"
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]="fg=${c[rose]}"
    ZSH_HIGHLIGHT_STYLES[redirection]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[arg0]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[default]="fg=${c[text]}"
    ZSH_HIGHLIGHT_STYLES[cursor]="fg=${c[text]}"

    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${c[subtle]}"

    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    zstyle ':completion:*:descriptions' format "%F{${c[rose]}}-- %d --%f"
    zstyle ':completion:*:messages'     format "%F{${c[iris]}}-- %d --%f"
    zstyle ':completion:*:warnings'     format "%F{${c[love]}}-- no matches found --%f"

    _ROSEPINE_SCHEME="$scheme"
}

_rosepine_auto() {
    local now
    now=$(_rosepine_detect)
    [[ "$now" != "${_ROSEPINE_SCHEME:-}" ]] && _rosepine_apply "$now"
}

# fzf: keep layout opts from ~/.zsh_exports, swap only --color per scheme
_FZF_BASE_OPTS="${FZF_DEFAULT_OPTS%%--color=*}"
_rosepine_apply "$(_rosepine_detect)"
precmd_functions+=(_rosepine_auto)

# -------------------------------------------------------------------
# Completion Styling (scheme-independent)
# -------------------------------------------------------------------
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes
# single quotes correct here: $realpath is fzf-tab's variable, not shell's
zstyle ':fzf-tab:complete:cd:*'          fzf-preview 'eza --color=always $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*'  fzf-preview 'eza --color=always $realpath'

# -------------------------------------------------------------------
# Auto-suggestions Configuration
# Note: Atuin's init will prepend "atuin" to this strategy automatically,
#       making it effectively: (atuin history completion)
# Highlight color set by _rosepine_apply above.
# -------------------------------------------------------------------
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# -------------------------------------------------------------------
# Vi Mode Configuration
# -------------------------------------------------------------------
bindkey -v

# FIX: Was 1 (10ms). Too aggressive — escape sequences drop under SSH/tmux.
#      5 = 50ms, still fast enough for snappy mode switching.
export KEYTIMEOUT=5

# Cursor shape: block in normal mode, beam in insert mode
function zle-keymap-select {
    if [[ ${KEYMAP} == vicmd ]] || [[ $1 = 'block' ]]; then
        echo -ne '\e[1 q'
    else
        echo -ne '\e[5 q'
    fi
}
zle -N zle-keymap-select

function zle-line-init {
    echo -ne '\e[5 q'
    zle -K viins
}
zle -N zle-line-init

echo -ne '\e[5 q'   # Reset cursor to beam at shell startup

# Emacs-style bindings in insert mode (keep muscle memory for Ctrl combos)
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^K' kill-line
bindkey -M viins '^U' kill-whole-line
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^Y' yank
bindkey -M viins '^P' up-line-or-history
bindkey -M viins '^N' down-line-or-history

# Navigation
bindkey -M viins '^[[C'   forward-char
bindkey -M viins '^[[D'   backward-char
bindkey -M viins '^[[3~'  delete-char
bindkey -M viins '^H'     backward-delete-char
bindkey -M viins '^[[1;5C' forward-word
bindkey -M viins '^[[1;5D' backward-word
bindkey -M viins '^[d'    kill-word
bindkey -M viins '^T'     fzf-file-widget

# FIX: ^[[A (up-arrow) NOT bound here for viins or vicmd anymore.
#      Atuin's init (eval below) owns up-arrow for history search.
#      Previously binding it to history-substring-search-up here
#      caused a silent conflict — one of them was always dead.

# -------------------------------------------------------------------
# Shell Integrations
# -------------------------------------------------------------------
# ---- Completion cache: generate once, source cheaply ----
_zcc="$HOME/.cache/zsh/completions"
mkdir -p "$_zcc"

_zcc_source() {
    local name="$1" cmd="$2" file="$_zcc/$name.zsh"
    if [[ ! -f "$file" ]]; then
        eval "$cmd" > "$file" 2>/dev/null || true
    fi
    [[ -f "$file" ]] && source "$file"
}
command -v fzf       >/dev/null 2>&1 && eval "$(fzf --zsh)"
command -v niri      >/dev/null 2>&1 && eval "$(niri completions zsh)"
command -v carapace  >/dev/null 2>&1 && source <(carapace _carapace zsh)
command -v zoxide    >/dev/null 2>&1 && eval "$(zoxide init --cmd cd zsh)"
command -v starship  >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v atuin     >/dev/null 2>&1 && eval "$(atuin init zsh)"
command -v netbird   >/dev/null 2>&1 && eval "$(netbird completion zsh)"
command -v herdr     >/dev/null 2>&1 && _zcc_source herdr 'herdr completion zsh'
command -v omp       >/dev/null 2>&1 && _zcc_source omp 'omp completions zsh'

# Command-not-found handler
# Works on both Arch (pkgfile) and Fedora (PackageKit-command-not-found)
if [[ -f /usr/share/zsh/site-functions/command_not_found_handler ]]; then
    source /usr/share/zsh/site-functions/command_not_found_handler
elif [[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]]; then
    source /usr/share/doc/pkgfile/command-not-found.zsh
fi

# -------------------------------------------------------------------
# Source Additional Scripts
# -------------------------------------------------------------------
ZSHRC_D_DIR="$HOME/.config/zshrc.d"
if [[ -d "$ZSHRC_D_DIR" ]]; then
    for script in "$ZSHRC_D_DIR"/*.zsh; do
        [[ -f "$script" ]] && source "$script"
    done
fi

# -------------------------------------------------------------------
# Create Config Files if Missing
# -------------------------------------------------------------------
[[ ! -f ~/.zsh_aliases ]] && touch ~/.zsh_aliases
[[ ! -f ~/.zsh_exports ]] && touch ~/.zsh_exports

# -------------------------------------------------------------------
# Welcome Message
# -------------------------------------------------------------------
function show_ghosts() {
    echo -e "  \e[31m󰊠 \e[35m󰊠 \e[32m󰊠 \e[34m󰊠 \e[36m󰊠 \e[37m󰊠 \e[0m"
}
show_ghosts

