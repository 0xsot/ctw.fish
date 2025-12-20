# ctw.fish

> Connect to WiFi from the Fish command line.

[![asciicast](https://asciinema.org/a/qkSyKdRMCkDarmvZAOVTdqd5O.svg)](https://asciinema.org/a/qkSyKdRMCkDarmvZAOVTdqd5O)

## Install

```fish
fisher install borngraced/ctw.fish
```

Or clone to `~/.config/fish/functions/`

## Usage

```fish
ctw              # list networks and connect
ctw `MyNetwork`    # connect directly
ctw -r           # rescan
ctw -s           # saved connections
ctw -d           # disconnect
```

## Requirements

- Linux: NetworkManager (nmcli)
- macOS: TODO!
