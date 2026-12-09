# symlink dotfiles
echo "symlinking dotfiles..."

ln -sF $(pwd)/configs/zshrc ~/.zshrc
ln -sF $(pwd)/configs/tmux.conf ~/.tmux.conf

ln -sF $(pwd)/configs/gitattributes ~/.gitattributes
ln -sF $(pwd)/configs/gitconfig ~/.gitconfig
ln -sF $(pwd)/configs/gitignore-global ~/.gitignore-global

ln -sF ~/Library/Mobile\ Documents/com~apple~CloudDocs/Dev/Configs/finicky.js ~/.finicky.js
ln -sF ~/Library/Mobile\ Documents/com~apple~CloudDocs/Dev/Configs/zshrc.local ~/.zshrc.local
ln -sF $(pwd)/configs/gemrc ~/.gemrc
ln -sF $(pwd)/configs/lldbinit ~/.lldbinit

mkdir -p ~/.vim
ln -sF $(pwd)/configs/vimrc ~/.vim/vimrc

mkdir -p ~/.config/ghostty
ln -sF $(pwd)/configs/ghostty ~/.config/ghostty/config.ghostty

touch ~/.hushlogin

echo "✓ symlink done"
