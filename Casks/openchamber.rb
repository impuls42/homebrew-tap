cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.10.2"
  sha256 arm:   "ee3dbef56e9be48a4dee40c93e315c5ca383d8a1c57cacc3096a5fab55eebd26",
         intel: "f3dced6610fec660a40c4df2e358f38a4a2921dd54b2d3687a254d4b226abda0"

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
