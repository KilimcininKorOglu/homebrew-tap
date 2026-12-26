cask "openrunner" do
  version "1.6.1"
  sha256 "29c9962522a460446a15b805c62d479dd2f6776bd054add6f8ac36af7c921fcd"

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
