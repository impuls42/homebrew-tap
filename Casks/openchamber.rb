cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.9.1"
  sha256 arm:   "ae0b47216accf992acf0e418ac28916aacdc7b13698fd23415b10eee7b5b0440",
         intel: "adc3a9d846167c3fc456f433fbb3c2993c7c78048ea2a4fd8f502c1af5a1de32"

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
