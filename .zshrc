# TeXLive
export MANPATH=/usr/local/texlive/2022/texmf-dist/doc/man:$MANPATH
export INFOPATH=/usr/local/texlive/2022/texmf-dist/doc/info:$INFOPATH

# homebrew
export HOMEBREW_NO_AUTO_UPDATE=1

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv 1>/dev/null 2>&1; then
	eval "$(pyenv init --path)"
fi

if [[ $(command -v exa) ]]; then
  alias ls=exa
fi

# nodenv
eval "$(nodenv init -)"

# rbenv
eval "$(rbenv init - zsh)"

# zoxide
eval "$(zoxide init zsh)"
alias zd='cd $(find ./* -type d -print | fzf)'

# キャッシュを削除
cache_dir=("/System/Library/Caches" \
  "/Library/Caches" \
  "/Library/Logs" \
  "~/Library/Caches" \
  "~/.cache" \
  "~/.npm" \
  "~/.Trash" \
  "~/Library/Containers/com.tinyspeck.slackmacgap/Data/Library/Application Support/Slack/Cache" \
  "~/Library/Developer/CoreSimulator/Caches" \
  "~/Library/Application Support/Google/Chrome/Profile 1/Service Worker/CacheStorage" \
  "~/Library/Application Support/discord/Cache" \
  "~/Library/Application Support/discord/Cache" \
)
rm_cache_str="sudo rm"
for dir in "${cache_dir[@]}"; do
  rm_cache_str+=" -rf $dir"
done
alias rm-cache=$rm_cache_str

# xcode
alias xcode="open -a /Applications/Xcode.app"

# 句読点切り替え
alias punc="sh ~/library/\"Application Support\"/google/JapaneseInput/scripts/punctuation.sh"

# PDF アウトライン化
outline() {
  if [ -z "$1" ]; then
    echo "Usage: outline <filename.pdf>"
    return 1
  fi
  infile="$1"
  outfile="${infile%.pdf}-outlined.pdf"
  gs -o "$outfile" -dNoOutputFonts -sDEVICE=pdfwrite "$infile"
}
