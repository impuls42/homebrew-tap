cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.9.0"
  sha256 arm:   "99169cf8c12b79f0fe5e67d2db6c8887dc34e61141592f3dc099212a35de6275",
         intel: "5ce149b4de5afd3ab3eff7996615303a191162dd8d20366745fcec71bb969fa3"

  url "https://github.com/openchamber/openchamber/releases/download/v#{version}/OpenChamber-#{version}-mac-#{arch}.dmg"
  name "OpenChamber"
  desc "Desktop and web interface for OpenCode AI agent"
  homepage "https://github.com/openchamber/openchamber"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "OpenChamber.app"

  zap trash: [
    "~/.config/openchamber",
    "~/Library/Caches/ai.opencode.openchamber/",
    "~/Library/WebKit/ai.opencode.openchamber/",
  ]
end
