cask "pocketr-daemon" do
  version "27.0101.8"
  sha256 "1223e4d4bb02d5697caa520f6508ea667dc32936fa888d3214d1915b04a8d2ea"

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
