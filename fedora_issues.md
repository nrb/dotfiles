# Fedora Compatibility Issues

## create_links.sh

### zsh not installed

The base `fedora:latest` container image does not include `zsh`. The `create_links.sh` script runs successfully and creates a symlink for `.zshrc`, but there is no shell to use it.

### Symlink conflicts for individual files

`create_links.sh` links `.config` and `.claude` as whole directories in its first pass, then later attempts to create individual symlinks for specific files within those directories. Because the parent directories are already symlinked, the target files already exist and the individual file symlinks cannot be created. The script prints `Remove X so that it can be linked` for each:

- `/home/nrb/.config/alacritty/alacritty.yml`
- `/home/nrb/.config/Code/User/settings.json`
- `/home/nrb/.config/nvim/init.vim`
- `/home/nrb/.claude/CLAUDE.md`
- `/home/nrb/.claude/settings.json`
- `/home/nrb/.claude/RTK.md`
- `/home/nrb/.claude/starship.toml`

## zsh startup (`.shellrc/zshrc.d/rc.zsh`)

The following errors appear on every zsh session start:

```
/home/nrb/.dotfiles/.shellrc/zshrc.d/rc.zsh:206: command not found: asdf
```

`starship`, `asdf`, and `fzf` are not installed on Fedora by default. The shell still starts after these errors.

`fzf` and `starship` are now installed via the Containerfile. `asdf` has no package in the standard Fedora repos and remains unresolved.

## Brew packages unavailable in standard Fedora repos

The following packages from `Brewfile.personal` have no equivalent in the default Fedora dnf repositories. Several packages install under a different name than their brew counterpart — those are handled in the Containerfile already.

| Brew package | Notes |
|---|---|
| `awscli` | Not packaged for Fedora; install via `pip install awscli` or the official AWS installer |
| `carthage` | macOS-only Swift dependency manager; no Linux equivalent |
| `goenv` | Not packaged; install from source or use system Go |
| `goreleaser` | Not packaged; install via the official binary or GitHub releases |
| `nativefier` | macOS-only; wraps web apps as Electron apps |
| `sonobuoy` | Not packaged; install via the official binary release |
| `starship` | Installed via `dnf copr enable atim/starship` in the Containerfile |
| `zsh-history-substring-search` | Not packaged (`zsh-lovers` is available but is unrelated documentation) |
| `tilt` (`tilt-dev/tap/tilt`) | Not packaged; install via the official install script |
| `mockery` (`vektra/tap/mockery`) | Not packaged; install via `go install` |
