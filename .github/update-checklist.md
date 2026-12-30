
**Review before merging.** This was created automatically. Passing tests mean it builds and installs, not that it is safe.

**Before approving the workflow run**
- [ ] One commit, changing only this package's `PKGBUILD` and `.SRCINFO`
- [ ] No unexpected URLs, dependencies or commands

**Upstream**
- [ ] The version is real and from the usual maintainers
- [ ] Release notes or commits look sane: no odd scripts, binaries or downloads
- [ ] Published checksums or signatures match, if there are any
- [ ] It has been out long enough for problems to surface

**Package**
- [ ] Dependencies, architectures and licences are still right
- [ ] Patches are still needed and still work
- [ ] Tests pass
- [ ] Upgraded with `makepkg -si`, and the main features work

**After merging, which publishes to the AUR**
- [ ] **Publish to AUR** passed, and the AUR shows the new version
