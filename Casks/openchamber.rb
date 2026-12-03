cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.8.2"
  sha256 arm:   "4390e482bd9033d9c3dd30d5b6c4d1b7d4b8ec2dd8c218b04f55392dcf1726cd",
         intel: "c34dadaced2bcafff62afcdeee670b3cf6777e7f0574cb49ebf9602458a8304c"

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
