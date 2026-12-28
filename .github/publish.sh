#!/bin/bash
# Pushes every package folder that differs from the AUR.
set -euo pipefail

tmp=$(mktemp -d)
chmod 755 "$tmp"
(umask 077; printf '%s\n' "$AUR_SSH_KEY" > "$tmp/key")
echo 'aur.archlinux.org ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEuBKrPzbawxA/k2g6NcyV5jmqwJ2s+zpgZGZ7tpLIcN' > "$tmp/known_hosts"
export GIT_SSH_COMMAND="ssh -i $tmp/key -o IdentitiesOnly=yes -o UserKnownHostsFile=$tmp/known_hosts"
git config --global user.name kanya-approve
git config --global user.email 6502571+kanya-approve@users.noreply.github.com

for pkgbuild in */PKGBUILD; do
  pkg=${pkgbuild%/PKGBUILD} aur=$tmp/aur/$pkg build=$tmp/build/$pkg
  git clone -q "ssh://aur@aur.archlinux.org/$pkg.git" "$aur"

  # makepkg refuses to run as root
  mkdir -p "$tmp/build"
  cp -r "$pkg" "$build"
  chown -R nobody "$build"
  makepkg() { (cd "$build" && runuser -u nobody -- env HOME="$build" makepkg "$@"); }

  find "$aur" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
  cp -r "$pkg/." "$aur"
  makepkg --printsrcinfo > "$aur/.SRCINFO"

  git -C "$aur" add -A
  if git -C "$aur" diff --cached --quiet; then
    echo "$pkg: unchanged"
    continue
  fi

  makepkg --verifysource --nodeps
  version=$(awk '$1 ~ /^(epoch|pkgver|pkgrel)$/ && !v[$1] {v[$1]=$3} END {print (v["epoch"] ? v["epoch"] ":" : "") v["pkgver"] "-" v["pkgrel"]}' "$aur/.SRCINFO")
  git -C "$aur" commit -qm "Update to $version"
  git -C "$aur" push -q origin HEAD:master
  echo "$pkg: published $version"
done
