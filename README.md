# My Dotfiles

## Setup on Mac with [nix-darwin] (WIP)

Apple Silicon Mac with macOS 26 or newer is required.

After setting up your machine and installing command-line tools, install [Lix] (a Nix implementation with modern nix-installer):

```sh
curl -sSf -L https://install.lix.systems/lix | sh -s -- install
```

Then clone this repository and setup [nix-darwin]:

```sh
git clone <repository-url> ~/dotfiles
sudo nix run \
  nix-darwin/nix-darwin-26.05#darwin-rebuild \
  -- switch --flake ~/dotfiles
```

## Setup on Mac with [Homebrew] (WIP)

> NOTE: This is an archive, don't use it!

After setting up your machine and installing command-line tools, install [Homebrew]:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install chezmoi and init:

```sh
brew install chezmoi
chezmoi init --apply <repository-url>
```

[Nix]: https://nixos.org
[Lix]: https://lix.systems
[nix-darwin]: https://github.com/nix-darwin/nix-darwin
[Homebrew]: https://brew.sh
