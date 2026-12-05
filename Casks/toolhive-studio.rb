cask "toolhive-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.43.0"
  sha256 arm:   "28886757b54604ded5bb81e12f527d03892f4a062a1a88a5c68e76718351cf8b",
         intel: "9d7844fe1c93c8eb1bc8a45565daa2db835649f5a34e88dae4a667db155f54d9"

  url "https://github.com/stacklok/toolhive-studio/releases/download/v#{version}/ToolHive-#{arch}.dmg",
      verified: "github.com/stacklok/toolhive-studio/"
  name "ToolHive Studio"
  desc "Install, manage and run MCP servers and connect them to AI agents"
  homepage "https://toolhive.dev/"

  livecheck do
    url :url
    strategy :github_releases do |json|
      json.filter_map do |r|
        next if r["prerelease"] || r["draft"]

        r["tag_name"].delete_prefix("v") if r["assets"]&.any? { |a| a["name"] == "ToolHive-arm64.dmg" }
      end.first
    end
  end

  depends_on macos: :ventura

  app "ToolHive.app"

  zap trash: [
    "~/Library/Application Support/toolhive",
    "~/Library/Logs/ToolHive",
  ]
end
