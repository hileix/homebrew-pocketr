cask "pocketr-daemon" do
  version "27.0101.5"
  sha256 "1fde8602917c5163db8a4d9d5bade630d202b7692e18bb5867b776c03a0369ed"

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
