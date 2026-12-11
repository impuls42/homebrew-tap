cask "toolhive-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.44.0"
  sha256 arm:   "f4f2586ea9139d5d85462630cae22774ac09e32c6e1b001776c8dca80cd25eeb",
         intel: "d26c736bfba1e94e440c69f39eb55bd3022a1ae39cd1785b87f5d9c1261e4653"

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
