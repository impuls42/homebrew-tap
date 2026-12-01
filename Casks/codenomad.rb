cask "codenomad" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "1228fa6e3cddbfb7e56b36403f5afbd4b9473f397b3bec97e161376d6283d0e6",
         intel: "8a5363e84ce98bb0cba6797060ad6b1fba1412627ef01702214ceee22b4ff88a"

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
