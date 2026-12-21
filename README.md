# Kofra Homebrew tap

Homebrew cask for [Kofra Desktop](https://vineetjk.github.io/kofra/use/desktop), the desktop app for
[Kofra](https://github.com/vineetjk/kofra), a self-hosted app store.

```bash
brew install vineetjk/tap/kofra-desktop
```

Homebrew asks you once to confirm that you trust this tap. Kofra Desktop then updates itself through the store
you connect it to; `brew upgrade` works too.

**About the first launch.** The Mac app isn't notarized by Apple yet. The cask clears macOS's quarantine flag after
installing, so it opens without the "Apple could not verify" warning. If you'd rather keep that check, install from
the [`.dmg`](https://github.com/vineetjk/kofra/releases/latest) instead and choose **Open Anyway** in
**System Settings → Privacy & Security**.

To remove it and its data: `brew uninstall --zap kofra-desktop`.

The cask is updated by Kofra's release workflow with each new version.
