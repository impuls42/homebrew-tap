cask "codenomad" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "202f09c676181cdd7140d02e4f85a7b5d13960dfdce40edaf134542ccd325e2e",
         intel: "8ac374d77c0a951fbc13f05fd653121c0230e1dab7bf223f0f8fbd9eb76fff91"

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
