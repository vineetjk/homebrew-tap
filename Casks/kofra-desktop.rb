cask "kofra-desktop" do
  version "0.8.0"
  sha256 "156dfc89cbbd70b25a5dc9d4f7b5d6272cc0183d753e30400226e40877cb7ae8"

  url "https://github.com/kofrahq/kofra/releases/download/v#{version}/kofra-desktop-#{version}-mac-universal.dmg"
  name "Kofra Desktop"
  desc "Install and update apps from your organisation's Kofra app store"
  homepage "https://kofrahq.github.io/kofra/"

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
