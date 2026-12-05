cask "codenomad-tauri" do
  arch arm: "arm64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "32cdeb7a108d384313cdeb7ebe33f3e997ac65905286db31a0dead430fb17203",
         intel: "f96d26557e16e614c6e220f4529d10ea5f375c9a0095aacec08c1c6a777f5a6a"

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
