#	dotfiles

``` shell
git clone https://github.com/ealeksandrov/dotfiles.git && cd dotfiles
make setup
```

`make setup` runs, in order:

* `make macos` — `./macos.sh [computer-name]` applies macOS defaults; asks for the computer name when no argument is given (empty answer keeps the current one)
* `make bootstrap` — installs Xcode Command Line Tools, Homebrew, everything in `brewfile`, and sets Homebrew zsh as the login shell
* `make symlink` — links configs into `~`

Open a new terminal afterwards; zsh plugins are cloned on first start.

### Private configs

Work-specific files live in iCloud Drive under `Dev/Configs/` and are symlinked by `symlink.sh`:

* `finicky.js` → `~/.finicky.js`
* `zshrc.local` → `~/.zshrc.local` (sourced at the end of `zshrc`)

Wait for iCloud Drive to finish syncing them before `make symlink`.

### Manual steps

* `defaults write wang.jianing.app.OpenInTerminal-Lite LiteDefaultTerminal Ghostty`
* Install Xcode
  * [Xcodes.app](https://github.com/RobotsAndPencils/XcodesApp)
  * settings
    * https://github.com/tonsky/FiraCode
      * `brew install --cask font-fira-code`
    * https://github.com/tonyarnold/XcodeThemes
    * Show Xcode build time: `defaults write com.apple.dt.Xcode ShowBuildOperationDuration -bool YES`

## Author

Created and maintained by Evgeny Aleksandrov ([@ealeksandrov](http://twitter.com/ealeksandrov)).

Based on:
- [mathiasbynens/dotfiles](https://github.com/mathiasbynens/dotfiles)
- [gmarik/dotfiles](https://github.com/gmarik/dotfiles)
- [atomantic/dotfiles](https://github.com/atomantic/dotfiles)

### License

MIT License. See the LICENSE file for more info.
