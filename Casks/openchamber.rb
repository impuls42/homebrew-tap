cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.11.2"
  sha256 arm:   "34ef37d14475e710d338e5a90a12981072a643383d75aad96d267cbca39c27af",
         intel: "e2d7f71691cc8903c9e54cfc5c474dfebe15d9a4c87748f90b537615257c526b"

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
