cask "pocketr" do
  version "27.0102.2"
  sha256 "46813f54730f1157a92d3f2b36628a31b879011d25b0d7071a52986942610124"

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
