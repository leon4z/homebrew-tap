cask "modus" do
  version "1.0.21"
  sha256 "c976ae14c959a5863f9984404e98b8dbf3c8303eaabca149c4ac30018991f8f5"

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
