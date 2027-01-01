cask "pocketr-daemon" do
  version "27.0101.7"
  sha256 "efbd18cb82870f89735a960564c280c774324e739e399ed73e870b160a9b0f37"

  url "https://github.com/hileix/homebrew-pocketr/releases/download/v#{version}/pocketr-daemon.zip"
  name "PocketR Daemon"
  desc "Connect PocketR to iOS simulators on your Mac"
  homepage "https://github.com/hileix/homebrew-pocketr"

  depends_on :macos
  depends_on arch: :arm64

  binary "pocketr-daemon/pocketr-daemon"

  caveats <<~EOS
    Run pocketr-daemon install to start at login or refresh the login item after an upgrade.
    Run pocketr-daemon uninstall before removing the cask.
  EOS
end
