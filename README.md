# aur-packages

Arch Linux packages I maintain on the [AUR](https://aur.archlinux.org/packages?K=kanya-approve&SeB=m).

| Package | Description |
|---|---|
| [lorex-cloud-client](lorex-cloud-client) | Lorex security camera and recorder client, run through Wine |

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

To add a package, add its folder here and its name to the list in [publish.yml](.github/workflows/publish.yml).

This repo has only build files. The software itself is downloaded from its publisher and keeps its own licence.
