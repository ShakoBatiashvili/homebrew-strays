# homebrew-strays

Homebrew tap for [Strays](https://github.com/ShakoBatiashvili/strays), a small menu-bar app and CLI that shows the
dev servers, AI coding sessions and scripts you left running, and stops them safely: no root, no internet, no
auto-update, no third-party code.

```sh
brew install ShakoBatiashvili/strays/strays
cp -R "$(brew --prefix strays)/Strays.app" ~/Applications/
open ~/Applications/Strays.app
```

The formula **builds Strays from a tagged source release on your Mac** (it needs Xcode 16 or later and takes
about a minute). There is no prebuilt binary: nothing to trust but the source. The `strays` command is installed
on your `PATH`; the app is built into the Homebrew prefix, so copy it to `~/Applications` as shown (and again after
each `brew upgrade strays`).

## About trust

Homebrew taps run Ruby code with your privileges, so Homebrew asks you to trust non-official taps. Installing the
fully qualified name above trusts **only this formula**, not the whole tap. Before installing you can read it:

```sh
brew cat ShakoBatiashvili/strays/strays
```

The formula pins the SHA-256 of the release tarball, which is a plain `git archive` of the tag. To check it:

```sh
git clone https://github.com/ShakoBatiashvili/strays.git && cd strays
git archive --format=tar.gz --prefix=strays-0.1.1/ -o strays-0.1.1.tar.gz v0.1.1
shasum -a 256 strays-0.1.1.tar.gz
```

## License

MIT
