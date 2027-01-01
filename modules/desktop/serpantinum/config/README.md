# Serpantinum settings

This folder is `~/.config/serpantinum` (linked by `modules/desktop/serpantinum/serpantinum.nix`).
Serpantinum writes `settings.json` here when you change something in its
settings window (Super+H). Commit the changes you want to keep.

If the shell also writes caches or other runtime state here, add those files
to `.gitignore` in this folder.

## Plugins

Plugins are installed manually, not declared in Nix. The
`programs.serpantinum.plugins` option doesn't work with this setup: it writes
`plugins.nix.json` into this folder, which is linked to the repo, and Home
Manager refuses to install a file outside `$HOME`.

After a fresh install, check which plugins are missing and reinstall them:

```sh
serpantinum plugin install serpantinum.phone-connect
```

Phone Connect also needs `programs.kdeconnect.enable = true` (set in
`modules/apps/kdeconnect.nix`).
