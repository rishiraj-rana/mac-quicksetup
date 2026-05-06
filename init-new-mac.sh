#!/usr/bin/env bash

# install brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# install OMZ
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# add powerlevel10k
brew install powerlevel10k
echo "source $(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme" >>~/.zshrc

# add python, terraform
brew install python@3.13 
brew install python3 python-tk@3.13
brew install tflint tfenv pre-commit gh

tfenv list-remote | head
tfenv install 1.14.9
tfenv use 1.14.9

# add nodejs, docker, and ollama
brew install node
brew install docker
brew install ollama

# install claude-code
brew install --cask claude
brew install --cask claude-code

# install claude plugin
npx claudepluginhub juliusbrussee/caveman --plugin caveman
npx claudepluginhub algoritma-dev/claude-plugins --plugin claude-mem
npx claudepluginhub jarrodwatts/claude-hud --plugin claude-hud
