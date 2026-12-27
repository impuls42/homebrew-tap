cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.12.1"
  sha256 arm:   "39fbcd9477e1b9bab6ff9c1b4bafcba61f46f485769611ba4f32eeb7ac1e4a89",
         intel: "e458fc10414447697da56efd06dd86c59dc934d8f103c5659f5a7e8a03024890"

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
