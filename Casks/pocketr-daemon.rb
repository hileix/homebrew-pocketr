cask "pocketr-daemon" do
  version "26.1231.6"
  sha256 "35728cd81c30f04d472ff18207806753d3ef5ed6f8fe5e8f7478616f94651653"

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
