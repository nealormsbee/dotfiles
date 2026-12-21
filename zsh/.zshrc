export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# oh-my-zsh (options: https://github.com/ohmyzsh/ohmyzsh/wiki/Settings)
export ZSH="$HOME/.oh-my-zsh"
zstyle ':omz:update' mode disabled  # updated by `scripts/daily` instead
DISABLE_UNTRACKED_FILES_DIRTY="true" # much faster git status in large repos
plugins=() # loaded with zinit, below
# Homebrew and zinit add their completions after oh-my-zsh has run `compinit`, which would have to run a second time to
# find them. It's slow, so list the directories up front instead.
fpath=(
	{/opt/homebrew,/usr/local,/home/linuxbrew/.linuxbrew}/share/zsh/site-functions(N)
	$HOME/.local/share/zinit/completions
	$fpath
)
source $ZSH/oh-my-zsh.sh # also sources custom/*.zsh, including the machine-specific env.zsh

export EDITOR='nvim'

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

# zsh completions
zinit ice wait blockf atpull'zinit creinstall -q .' lucid
zinit light zsh-users/zsh-completions

# cmd syntax highlighting
zinit ice wait atinit"zpcdreplay" lucid # apply the `compdef` calls that zinit recorded while loading plugins
zinit light zdharma-continuum/fast-syntax-highlighting

# cmd suggestions
zinit ice wait atload"_zsh_autosuggest_start" lucid
zinit light zsh-users/zsh-autosuggestions

# oh-my-zsh plugins

## git
zinit ice wait lucid
zinit snippet OMZP::git/git.plugin.zsh

## jump
zinit ice wait lucid
zinit snippet OMZP::jump/jump.plugin.zsh

# pure shell theme
zinit ice compile'(pure|async).zsh' pick'async.zsh' src'pure.zsh'
zinit light sindresorhus/pure

# ensure that the homebrew env vars are set. `brew shellenv` is slow and its output only changes when Homebrew does, so cache it
brew_env="${XDG_CACHE_HOME:-$HOME/.cache}/brew-shellenv.zsh"
if [[ ! -s $brew_env || ${commands[brew]:A:h:h}/Library/Homebrew/cmd/shellenv.sh -nt $brew_env ]]; then
	mkdir -p "${brew_env:h}"
	brew shellenv zsh >| "$brew_env"
fi
source "$brew_env"
unset brew_env

# Prompt update for kube-ps1
if [ -f "$HOMEBREW_PREFIX/opt/kube-ps1/share/kube-ps1.sh" ]; then
	source "$HOMEBREW_PREFIX/opt/kube-ps1/share/kube-ps1.sh"
	PS1='$(kube_ps1)'$PS1
fi

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# Put Volta and Cargo back in front of Homebrew, so that its copies of node, rust, etc. never win. .zshenv already adds both
# for non-interactive shells, but `brew shellenv` (above) puts Homebrew first.
typeset -U path # $path is the array version of $PATH. -U keeps only the first copy of each entry, so re-adding one moves it
path=($VOLTA_HOME/bin $HOME/.cargo/bin $path) # rebuild it with these two at the front, followed by everything else
