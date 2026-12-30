cask "modus" do
  version "1.0.22"
  sha256 "264fbfc9c4b6e2b5cd43c75af80436074957a8aebcd7c6a71f8f75104825a7e4"

  url "https://github.com/leon4z/Modus/releases/download/v#{version}/Modus_#{version}_aarch64.dmg"
  name "Modus"
  desc "Manage rules, Skills, MCP servers, hooks and config files for AI coding agents"
  homepage "https://modus.byleon.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Modus.app"

  # No zap: ~/.modus holds the user's own rules and backups.
end
