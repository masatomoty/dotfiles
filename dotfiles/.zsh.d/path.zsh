# `eval "$(tool init)"` は毎回プロセス起動で遅いので、出力をキャッシュする。
# ツール本体が更新されたら (バイナリの方が新しければ) 作り直す。
_cached_eval() {
  local name=$1; shift
  local bin=${commands[$1]}
  [[ -z $bin ]] && return
  local cache=${XDG_CACHE_HOME:-$HOME/.cache}/zsh-init/$name.zsh
  if [[ ! -s $cache || ${bin:A} -nt $cache ]]; then
    mkdir -p ${cache:h}
    "$@" >| $cache
  fi
  source $cache
}

export LDFLAGS="-L/usr/local/opt/zlib/lib"
export CPPFLAGS="-I/usr/local/opt/zlib/include"

export PATH="$PATH:/usr/local/bin:/usr/local/sbin"
export GOPATH=$HOME/dev
export PATH="$PATH:$GOP:ATH/bin"
export PGDATA=/usr/local/var/postgres
export PATH="$GOPATH/bin:$PATH"
export GOBIN=$GOPATH/bin

export PATH=$PATH:/usr/local/Cellar/libpq/14.3/bin/:~/bin/

# rust
export PATH="$HOME/.cargo/bin:$PATH"

# rbebv
export PATH="$HOME/.rbenv/bin:$PATH" 
_cached_eval rbenv rbenv init - --no-rehash zsh

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
_cached_eval pyenv pyenv init - --no-rehash zsh

# node
if [ -d ${HOME}/node_modules/.bin ]; then
  export PATH=${PATH}:${HOME}/node_modules/.bin
fi

# volta
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

# nvim
export NVM_DIR="/Users/masatomotoyama/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"  # This loads nvm

# direnv
_cached_eval direnv direnv hook zsh

# zoxide
_cached_eval zoxide zoxide init zsh --hook prompt

# font
export TERM=xterm-256color

# claude
export PATH="$HOME/.local/bin:$PATH"
