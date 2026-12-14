# terminal-graphics/tap

The [Homebrew](https://brew.sh) tap for [tgk](https://github.com/terminal-graphics/tgk), the Terminal Graphics Kit: images, interactive charts, and web pages in your terminal.

## Install

Requires a Mac with Apple silicon and macOS 15 Sequoia or later.

```sh
brew install --cask terminal-graphics/tap/tgk
```

This installs the `tg` command, its bundled runtime, and shell completions for bash, zsh, and fish. The first time you install it, Homebrew adds this tap and asks you to confirm that you trust the `tgk` cask.

Check what your terminal supports and try the demo:

```sh
tg doctor
tg demo
```

## Update and uninstall

- Update: `brew upgrade --cask tgk`
- Uninstall: `brew uninstall --cask tgk` (add `--zap` to remove tgk's caches too)

## Where the cask comes from

`Casks/tgk.rb` is generated on each tgk release from the [`packaging/homebrew/tgk.rb`](https://github.com/terminal-graphics/tgk/blob/main/packaging/homebrew/tgk.rb) template (see [Releasing tgk](https://github.com/terminal-graphics/tgk/blob/main/docs/releasing.md)). To change the cask, edit that template instead of this repository. If you run into a problem, please open an issue in the [tgk repository](https://github.com/terminal-graphics/tgk/issues).

## License

[MIT](LICENSE)
