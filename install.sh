#!/bin/bash
set -e

echo "Starting wks-bootstrap..."

# Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Detected macOS. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    echo "Installing lastpass-cli and chezmoi..."
    brew install lastpass-cli chezmoi
elif [[ -f /etc/os-release ]] && grep -q "ID=debian\|ID=ubuntu" /etc/os-release; then
    echo "Detected Debian/Ubuntu. Updating apt..."
    sudo apt update
    sudo apt install -y curl wget
    echo "Installing lastpass-cli and chezmoi..."
    # Download binaries if apt doesn't have them (adjust URLs as needed)
    curl -L https://github.com/lastpass/lastpass-cli/releases/download/v1.6.1/lastpass-cli_1.6.1_amd64.deb -o lpass.deb
    sudo dpkg -i lpass.deb || sudo apt install -f -y
    curl -L https://github.com/twpayne/chezmoi/releases/download/v2.68.1/chezmoi_2.68.1_linux_amd64.tar.gz -o chezmoi.tar.gz
    tar -xzf chezmoi.tar.gz && sudo mv chezmoi /usr/local/bin/
else
    echo "Unsupported OS. Exiting."
    exit 1
fi

# LastPass login
echo "Enter your LastPass email:"
read EMAIL
lpass login "$EMAIL"

# Prompt for GitHub details
echo "Enter your GitHub username:"
read USERNAME
echo "Enter your private dotfiles repo name (e.g., dotfiles):"
read REPO

# Chezmoi init with private repo
PAT=$(lpass show --password "github-pat")
chezmoi init --apply "https://$USERNAME:$PAT@github.com/$USERNAME/$REPO.git"

echo "Bootstrap complete! Run 'chezmoi apply' to install zsh, starship, devbox, etc."