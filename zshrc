export BOOT="$HOME/.boot"
export XDG_CONFIG_HOME="$BOOT/config"
export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship.toml"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH" # Prefer Homebrew binaries over system ones (e.g. nano)
export PATH="$HOME/.local/bin:$BOOT/bin:$PATH" # User-local and Boot scripts

export HISTSIZE=1000000000
export SAVEHIST="$HISTSIZE"

setopt EXTENDED_HISTORY
setopt autocd

# Enable interactive completion menu & case-insensitive matching + 1-typo fuzzy matching
autoload -U compinit
compinit -C

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|?=**'

eval "$(fzf --zsh)"
eval "$(starship init zsh)"

blocksay "${HOST%%.*}"

# Panic's Nova is opened as `nova <file/dir>`, but zsh's stock completion for
# the unrelated OpenStack `nova` CLI hijacks `nova <tab>` with bogus subcommands.
# Override it to complete plain file/directory paths instead.
compdef _files nova
