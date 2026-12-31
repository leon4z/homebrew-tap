cask "modus" do
  version "1.0.24"
  sha256 "0ffc5a7a1bad77345d4be3c2b5bf0d9f9c71a53249302bb67c25422c00bcecf3"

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
