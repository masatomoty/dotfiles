.PHONY: all install link port

all: install

install: link port

# dotfiles/ -> ~ , config/ -> ~/.config にシンボリックリンクを張る
link:
	./link.sh

port:
	grep -v '^#' ports.txt | grep -v '^[[:space:]]*$$' | awk '{print $$1}' | xargs sudo port install
