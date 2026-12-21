cask "kofra-desktop" do
  version "0.6.0"
  sha256 "72c45e222043077ab94dd8d3a6d96b27aa642aa713c141db7d2f2b5413149220"

  url "https://github.com/vineetjk/kofra/releases/download/v#{version}/kofra-desktop-#{version}-mac-universal.dmg"
  name "Kofra Desktop"
  desc "Install and update apps from your organisation's Kofra app store"
  homepage "https://vineetjk.github.io/kofra/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Kofra Desktop updates itself through the store it's connected to.
  auto_updates true

  app "Kofra Desktop.app"

  # The app isn't notarized by Apple yet, so macOS would block the first launch. Installing it
  # through this tap is the choice to trust it, so the quarantine flag is cleared here.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Kofra Desktop.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/dev.kofra.desktop",
    "~/Library/Caches/dev.kofra.desktop",
    "~/Library/Saved Application State/dev.kofra.desktop.savedState",
    "~/Library/WebKit/dev.kofra.desktop",
  ]
end
