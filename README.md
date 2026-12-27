# homebrew-tap

Homebrew tap for [kodejeet](https://github.com/kodejeet) projects.

## Install Lilt

[Lilt](https://github.com/kodejeet/lilt) is a keyboard-driven application launcher for Linux on Wayland and X11.

```sh
brew tap kodejeet/tap
brew trust --formula kodejeet/tap/lilt  # Homebrew 7+
brew install kodejeet/tap/lilt
```

Run `lilt` or bind **Alt+Space** to the path printed by `echo "$(brew --prefix)/bin/lilt"`. The formula builds a checksum-verified development snapshot. To build the latest `main` instead, use `brew install --HEAD kodejeet/tap/lilt`.

## Install khat

```sh
brew tap kodejeet/tap
brew trust kodejeet/tap # required on Homebrew 7+
brew install khat
```

Pass `--HEAD` to track `main`.

Requires Linux (Ubuntu 24.10+ / GNOME recommended). See
[kodejeet/khat](https://github.com/kodejeet/khat) for setup, desktop
integration, and documentation.
