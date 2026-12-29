# aur-packages

Arch Linux packages I maintain on the [AUR](https://aur.archlinux.org/packages?K=kanya-approve&SeB=m).

| Package | Description |
|---|---|
| [fingertip-git](fingertip-git) | Handshake resolver in the menu bar, with stateless DANE |
| [lorex-cloud-client](lorex-cloud-client) | Lorex security camera and recorder client, run through Wine |
| [melba-bin](melba-bin) | Melba, a native Apple Music client (prebuilt) |
| [melba-git](melba-git) | Melba, built from the latest source |
| [waydroid-apple-music](waydroid-apple-music) | Bit-perfect Apple Music on Waydroid |

## Install

```
git clone https://github.com/kanya-approve/aur-packages
cd aur-packages/lorex-cloud-client
makepkg -si
```

## Update a package

1. Edit the files in the package's folder. Raise `pkgrel` if the version is the same.
2. Run `updpkgsums && makepkg --printsrcinfo > .SRCINFO`, then test with `makepkg -si`.
3. Push to `main`. A GitHub Action publishes the changes to the AUR and overwrites anything edited there directly.

A daily job runs [`update.sh`](update.sh) and opens a pull request when a `-bin` or `-git` package has a new version. Merging it publishes the update.

To add a package, add its folder here.

This repo has only build files. The software itself is downloaded from its publisher and keeps its own licence.
