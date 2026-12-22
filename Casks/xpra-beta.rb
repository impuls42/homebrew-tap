cask "xpra-beta" do
  arch arm: "arm64"

  version "8.0,44419"
  sha256 arm: "140a66105e07a3d3eaf39edcefac6d65d353c99329a949759f8c9310f6ac8686"

  revision_suffix = version.csv.second.present? ? "-r#{version.csv.second}" : ""
  url "https://xpra.org/beta/MacOS/#{arch}/Xpra-#{arch}-#{version.csv.first}#{revision_suffix}.dmg"
  name "Xpra Beta"
  desc "Screen and application forwarding system (beta builds)"
  homepage "https://xpra.org/"

  livecheck do
    url "https://xpra.org/beta/MacOS/arm64/"
    regex(/Xpra-arm64[_-]v?(\d+(?:\.\d+)+)-r(\d+)\.dmg["' >]/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        v, r = match
        "#{v},#{r}"
      end
    end
  end

  conflicts_with cask: "xpra"
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Xpra.app"
  command_wrapper "xpra",
                  executable: "#{appdir}/Xpra.app/Contents/MacOS/Xpra"

  postflight_steps do
    run "/usr/bin/codesign",
        args:           ["--force", "--deep", "--sign", "-", "{{appdir}}/Xpra.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/Xpra.app"]
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Xpra.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/Xpra.app"]
  end

  zap delete: "/Library/Application Support/Xpra",
      trash:  [
        "~/Library/Application Support/Xpra",
        "~/Library/Saved Application State/org.xpra.xpra.savedState",
      ]
end
