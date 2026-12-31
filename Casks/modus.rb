cask "modus" do
  version "1.0.23"
  sha256 "0a31f7c5aa93fce9bbaa6b23544ed6ba1df9a5be7431c598fa3ac241c2232107"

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
