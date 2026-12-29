#!/bin/bash
# Updates every -bin package to its latest GitHub release and every -git package to its latest commit.
set -e
cd "$(dirname "$0")"

for package in *-bin *-git; do (
  cd "$package"
  if [[ $package == *-git ]]; then
    makepkg --nobuild --nodeps --noprepare
  else
    source PKGBUILD
    latest=$(curl -fsSLo /dev/null -w '%{url_effective}' "$url/releases/latest")
    latest=${latest##*/v}
    # This goes into a shell script, so accept nothing but digits and dots.
    [[ $latest =~ ^[0-9.]+$ ]] || { echo "Unexpected $package version: $latest" >&2; exit 1; }
    if [[ $latest == "$pkgver" ]]; then exit; fi
    sed -i "s/^pkgver=.*/pkgver=$latest/; s/^pkgrel=.*/pkgrel=1/" PKGBUILD
    updpkgsums
  fi
  makepkg --printsrcinfo > .SRCINFO
); done
