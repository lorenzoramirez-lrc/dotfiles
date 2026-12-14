alias vim='nvim'
alias draw='open http://excalidraw.com'
alias ls='ls --color=auto'


setopt HIST_IGNORE_ALL_DUPS
setopt PROMPT_SUBST
export HISTSIZE=10000
export SAVEHIST=10000

git_branch() {
  local branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  [[ -n $branch ]] && echo "($branch)"
}

PROMPT='%F{245}%1~%f %F{115}$(git_branch)%f λ '

export LS_COLORS="di=1;38;5;110:ex=1;38;5;108"


### Plugins

ZSH_PLUGIN_DIR="${ZDOTDIR:-$HOME/.config/zsh}/plugins"

### Auto-Suggestions
if [ -d "$ZSH_PLUGIN_DIR/zsh-autosuggestions" ]; then
    source "$ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
    
    bindkey '^J' autosuggest-accept
fi


### Auto Completion 
fpath=($ZSH_PLUGIN_DIR/zsh-completions/src $fpath)
rm -f ~/.zcompdump
autoload -Uz compinit
compinit



