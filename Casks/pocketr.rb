cask "pocketr" do
  version "27.0101.9"
  sha256 "347168571d95c3767270d007eee4f96a00382d9eb22f8f9803499f347881c36d"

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
