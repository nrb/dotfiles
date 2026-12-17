This repository holds my dot files for personal environment configuration.
It is currently optimized for macOS.

Create a Containerfile with the latest version of Fedora that will check out the repository with `git` and then attempt to use `create_links.sh`.
Use the `nrb` user.

Document any failures in `fedora_issues.md`. Do not diagnose them, just report them.
I will iterate on failures once they're known.

Some likely failures will be:

- Package installation assumes nearly everything will be available through `brew`. Fedora uses `dnf` by default. Package names are also likely to differ.
- Fully qualified paths will differ - `/Users/nrb` on macOS, `/home/nrb` on Fedora.

This isn't an exhaustive list, just ones I'm aware of currently.
