# Modern ls.
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons=auto'
  alias ll='eza -lah --icons=auto'
  alias la='eza -a --icons=auto'
else
  alias ll='ls -lah'
  alias la='ls -a'
fi

# bat: Debian uses batcat; macOS/Homebrew uses bat.
if command -v batcat >/dev/null 2>&1; then
  alias cat='batcat --paging=never'
  alias bat='batcat'
elif command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
fi

# fd: Debian uses fdfind; macOS/Homebrew uses fd.
if command -v fdfind >/dev/null 2>&1; then
  alias fd='fdfind'
fi

alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias reload-zsh='source ~/.zshrc'
alias ysoserial='java -jar /opt/software/ysoserial.jar'
