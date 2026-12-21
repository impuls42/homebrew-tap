cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.11.1"
  sha256 arm:   "20a92fbe704472c6a20c3221fad59a04b39ca8e740bd6dc997a3aecd714f0d0f",
         intel: "f97acaf8161df109e9ee8edd41d5095bfb6f6eeddeeb9bc8d230f0e28f10b56f"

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
