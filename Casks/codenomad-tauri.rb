cask "codenomad-tauri" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "7c79d973340d94c2070560e10e44ab2972b39314ae5ca75ceac3925c606727de",
         intel: "41ba82c74f14130ed381ed1b3a132612e504c6a15b4c0e678c1ae760f230869d"

  url "https://github.com/NeuralNomadsAI/CodeNomad/releases/download/v#{version}/CodeNomad-Tauri-macos-#{arch}-#{version}.zip"
  name "CodeNomad Tauri"
  desc "Tauri-based desktop app for CodeNomad"
  homepage "https://github.com/NeuralNomadsAI/CodeNomad"

  livecheck do
    url :url
    strategy :github_releases
  end

  conflicts_with cask: "codenomad"
  depends_on macos: :sonoma

  app "CodeNomad.app"

  zap trash: [
    "~/Library/Caches/ai.neuralnomads.codenomad.client",
    "~/Library/WebKit/ai.neuralnomads.codenomad.client",
  ]
end
