#!/bin/bash
# Common shell configuration for both bash and zsh

# PATH management - remove duplicates
_path=""
for _p in $(echo $PATH | tr ':' ' '); do
  case ":${_path}:" in
    *:"${_p}":* )
      ;;
    * )
      if [ "$_path" ]; then
        _path="$_path:$_p"
      else
        _path=$_p
      fi
      ;;
  esac
done
PATH=$_path
unset _p
unset _path

# Add Homebrew paths
PATH=$PATH:/opt/homebrew/bin/
PATH=$PATH:/opt/homebrew/anaconda3/bin/

# Prepend user-local tool paths (if present and not already in PATH)
for _dir in "$HOME/.antigravity-ide/antigravity-ide/bin" "$HOME/.local/bin"; do
    if [ -d "$_dir" ]; then
        case ":$PATH:" in
            *":$_dir:"*) ;;
            *) PATH="$_dir:$PATH" ;;
        esac
    fi
done
unset _dir
export PATH

# diff -> colordiff
if [[ -x `which colordiff` ]]; then
  alias diff='colordiff'
else
  alias diff='diff'
fi

# ls color configuration
if [ "$(uname)" = 'Darwin' ]; then
    # macOS - optimized for dark background
    export LSCOLORS=Gxfxcxdxbxegedabagacad
    alias ls='ls -G'
    
    # Use GNU coreutils if available (brew install coreutils)
    if command -v gls > /dev/null; then
        alias ls='gls --color=auto'
    fi
else
    # Linux - use standard colors
    alias ls='ls --color=auto'
fi

# Use dircolors if available for standard color support
if command -v dircolors > /dev/null; then
    if [ -r ~/.dircolors ]; then
        eval "$(dircolors -b ~/.dircolors)"
    else
        eval "$(dircolors -b)"
    fi
fi

# zoxide (smarter cd)
if type zoxide > /dev/null 2>&1; then
    # Will be initialized in shell-specific config
    export _ZO_ECHO=1
fi

# fzf configuration (minimal)
if type fzf > /dev/null 2>&1; then
    export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border"
    # Use fd for fzf if available
    if type fd > /dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
    fi
fi

# Useful functions (human use)
# fzf + cd
fcd() {
    local dir
    dir=$(fd --type d --hidden --follow --exclude .git 2>/dev/null | fzf +m) && cd "$dir"
}

# fzf + vim/editor
fv() {
    local file
    file=$(fzf --preview 'head -100 {}') && ${EDITOR:-vim} "$file"
}

# fzf + git log
fgl() {
    git log --oneline | fzf --preview 'git show {1}' | cut -d' ' -f1 | xargs git show
}

# =============================================================================
# ghq - Git repository manager
# =============================================================================
if type ghq > /dev/null 2>&1; then
    export GHQ_ROOT="$HOME/ghq"

    # ghq + fzf: Jump to repository with Ctrl+G (defined in shell-specific config)
    # Function to select repository
    ghq-fzf() {
        local repo
        repo=$(ghq list | fzf --preview "ls -la $(ghq root)/{}")
        if [ -n "$repo" ]; then
            cd "$(ghq root)/$repo"
        fi
    }
fi

# =============================================================================
# direnv - Directory-specific environment
# =============================================================================
if type direnv > /dev/null 2>&1; then
    # Hook is initialized in shell-specific config
    export DIRENV_LOG_FORMAT=""  # Suppress output
fi

# =============================================================================
# Antigravity (macOS)
# =============================================================================
if [ "$(uname)" = 'Darwin' ]; then
    # Antigravity IDE で開く（例: agi または agi ../other-repo）
    agi() {
        open -a "Antigravity IDE" "${1:-.}"
    }

    # Antigravity App（GUI 対話アプリ）を開く（例: aga または aga ../other-repo）
    aga() {
        open -a "Antigravity" "${1:-.}"
    }
fi
