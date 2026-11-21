# NativeTerm Homebrew tap

[NativeTerm](https://nativeterm.app) arranges your terminal windows with global hotkeys.

```sh
brew install --cask nativeterm/tap/nativeterm
```

NativeTerm updates itself through Sparkle (the cask sets `auto_updates true`), so `brew upgrade` leaves it alone.
To remove it:

```sh
brew uninstall --cask nativeterm          # keeps your projects, layouts and settings
brew uninstall --cask --zap nativeterm    # also removes them
```

Neither command removes your license. It stays in your login Keychain, so a reinstall picks it up again.

This cask is updated automatically by NativeTerm's release script. Please report problems at
<https://nativeterm.app>.
