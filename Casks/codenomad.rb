cask "codenomad" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "883b14238b298bcad246e549bf925533d1194cdf116aaeb8da20934647e0c865",
         intel: "0671e857fc637e3aa6e352978b84247eed946b2f69f198e1581c25bf24973068"

  url "https://github.com/NeuralNomadsAI/CodeNomad/releases/download/v#{version}/CodeNomad-Electron-macos-#{arch}-#{version}.zip"
  name "CodeNomad"
  desc "AI-powered coding assistant with remote development and sidecar support"
  homepage "https://github.com/NeuralNomadsAI/CodeNomad"

  livecheck do
    url :url
    strategy :github_releases
  end

  conflicts_with cask: "codenomad-tauri"
  depends_on macos: :ventura

  app "CodeNomad.app"

  zap trash: "~/Library/Application Support/@neuralnomads/codenomad-electron-app"
end
