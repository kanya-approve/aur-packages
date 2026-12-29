
**Review this before merging.** It was created automatically and nobody has checked it. The tests only show that the package builds and installs, not that it is safe or works.

### 1. Before approving the workflow run

- Only `PKGBUILD` and `.SRCINFO` changed, both in this package's folder.
- There is a single commit, made by the update job.
- Nothing in the diff is unexpected, such as a new download address, dependency, command or install script.

### 2. Check the new version

- It exists at the project's `url` in the `PKGBUILD`, as an official release, download or commit.
- It was published by the project's usual maintainers, in the usual place.
- The release notes or commits since the last version make sense. Look closely at new maintainers, build or install scripts, bundled binaries and anything that downloads or runs code.
- If the project publishes checksums or signatures, they match the files this package downloads.
- If it was only just released, consider waiting a few days in case a problem is reported.

### 3. Check the package

- Dependencies, architectures and licences still match the project.
- Patches, workarounds and extra files in this folder are still needed and still work.

### 4. Try it

- The tests passed on the latest commit.
- Check out this branch and run `makepkg -si` in the package's folder, upgrading from the published version.
- Open the program and use its main features. Existing settings and data still work.

### 5. Merge

Merging publishes to the AUR, where people will install it. Afterwards, check that the **Publish to AUR** workflow passed and the AUR page shows the new version.

If something looks wrong, leave this open and unmerged. If you close it, the next daily run opens it again.
