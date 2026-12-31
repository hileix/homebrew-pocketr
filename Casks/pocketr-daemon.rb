cask "pocketr-daemon" do
  version "26.1231.22"
  sha256 "44eacf31fa3642fe28b41bb0ab814b3f4c087dc28a6c87ff4d445d3a8d23e224"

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
