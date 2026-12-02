.PHONY: all install link brew

all: install

install: link brew

# dotfiles/ -> ~ , config/ -> ~/.config にシンボリックリンクを張る
link:
	./link.sh

brew:
	brew bundle --file=Brewfile
