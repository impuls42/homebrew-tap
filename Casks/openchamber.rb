cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.12.0"
  sha256 arm:   "1bb52d84da3a7f9b3928c080f57c6457be8b03376a43acdd6c6a7afd45d8f6ab",
         intel: "5a87a9d3691c1c5f144fdfbbecda8ca8fa9f88935234a615ea6e3b240cc80a56"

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
