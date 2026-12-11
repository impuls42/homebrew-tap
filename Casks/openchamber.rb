cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.10.0"
  sha256 arm:   "37354708007d21e1bf8a1ec8ddeb75a93be93f50505590d65f2883a308d0b0c6",
         intel: "e138ace0c619e1d52ddd3ecc00e9f3605c48a1831a5541c956d935876773bfe9"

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
