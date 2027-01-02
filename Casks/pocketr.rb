cask "pocketr" do
  version "27.0102.3"
  sha256 "093869a08a34c143823443db4d844a9460ee719d7a45cdc8028ceae56ea6e1fc"

  url "https://github.com/hileix/homebrew-pocketr/releases/download/v#{version}/PocketR.app.zip"
  name "PocketR Daemon"
  desc "Connect PocketR to iOS simulators on your Mac"
  homepage "https://github.com/hileix/homebrew-pocketr"

  depends_on :macos
  depends_on arch: :arm64

  conflicts_with cask: "pocketr-daemon"
  app "PocketR.app"
  binary "#{appdir}/PocketR.app/Contents/MacOS/pocketr-daemon"

  caveats <<~EOS
    Install in /Applications. Open PocketR or run pocketr-daemon install after installing or upgrading.
    Run pocketr-daemon uninstall before removing the cask.
  EOS
end
