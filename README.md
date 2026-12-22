# dotfiles

```sh
make link   # dotfiles/ -> ~ , config/ -> ~/.config にシンボリックリンク
make port   # ports.txt のパッケージをインストール(MacPorts)
make        # 上記両方
```

Intel Mac では Homebrew が新規インストールをサポートしなくなったため、MacPorts (`/opt/local`) を使う。
`ports.txt` にコメントで書いた通り、以下は MacPorts に該当ポートが無いか名前が別物なので `make port` の対象外:
- `ecspresso`: GitHub Release から手動導入
- `pyenv`: 該当ポートなし
- `volta`: 同名の別ソフトが存在するため導入禁止。公式インストーラーを使う
- `font-hack-nerd-font`: 該当ポートなし。Nerd Fonts公式配布元から手動導入
- `ngrok`: 該当ポートなし
