cask "openrunner" do
  version "2.0.0"
  sha256 "5af579915b9ca1a56932cb81956d1eba7adc0e3c3175181e0716e1b14e159753"

  url "https://github.com/Open-Runner/OpenRunner/releases/download/v#{version}/openrunner-darwin-arm64.tar.gz"
  name "OpenRunner"
  desc "Self-hosted runner for GitHub Actions"
  homepage "https://github.com/Open-Runner/OpenRunner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  installer script: {
    executable: "cask.sh",
    args:       ["install", version.to_s],
  }
  binary "openrunner.sh", target: "openrunner"

  # The script leaves the service alone during an upgrade.
  uninstall script: {
    executable: "cask.sh",
    args:       ["remove"],
  }

  zap trash: [
    "~/.config/openrunner",
    "~/.local/share/openrunner",
    "~/Library/Logs/openrunner",
  ]

  caveats <<~EOS
    The first installation starts the service. It also starts at each login.
    Add a repository or an organization with:
      openrunner configure
  EOS
end
