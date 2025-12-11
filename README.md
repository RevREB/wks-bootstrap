# wks-bootstrap

A bootstrap script to set up Chezmoi on macOS or Debian/Ubuntu systems.

## Usage

Run the following command to bootstrap your system:

```bash
curl -fsSL https://raw.githubusercontent.com/youruser/wks-bootstrap/main/install.sh | bash
```

This will:
- Install Homebrew (macOS) or update apt (Debian/Ubuntu)
- Install LastPass CLI and Chezmoi
- Prompt for LastPass login
- Initialize Chezmoi with your private dotfiles repo

After running, execute `chezmoi apply` to install additional tools like zsh, starship, devbox, etc.

## Requirements

- Internet connection
- Sudo access (for Linux installs)
- LastPass account with stored GitHub PAT (entry name: "github-pat")

## Supported OS

- macOS
- Debian
- Ubuntu

## Next Steps

Once bootstrapped, use Chezmoi to manage your dotfiles and installs declaratively.