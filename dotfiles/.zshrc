## PATH
[ -f $ZSHDIR/path.zsh ] && . $ZSHDIR/path.zsh

## zsh
[ -f $ZSHDIR/zsh-ext.zsh ] && . $ZSHDIR/zsh-ext.zsh

#$ utility
[ -f $ZSHDIR/func.zsh ] && . $ZSHDIR/func.zsh

## fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
[ -f $ZSHDIR/fzf-func.zsh ] && . $ZSHDIR/fzf-func.zsh

## Others
[ -f $ZSHDIR/alias.zsh ] && . $ZSHDIR/alias.zsh

# starship
[[ $(uname -m) == x86_64 ]] && export STARSHIP_ARCH=x86_64
_cached_eval starship starship init zsh

