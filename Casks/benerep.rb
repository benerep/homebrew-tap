cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "7c56d83ae080c3e91125b67396c21a804580075e33d13bfbd3b0d2839c69ed53",
         intel: "eeedde1df82402636ef04e1f40921303ed5eec23c6698b1fb57eaed6c69b8c50"

  url "https://github.com/benerep/homebrew-tap/releases/download/v#{version}/BeneRep-#{version}-mac-#{arch}.dmg"
  name "BeneRep"
  desc "Employee benefits field sales, agency CRM, and renewal management desktop app"
  homepage "https://www.benerep.com/download"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "BeneRep.app"

  zap trash: [
    "~/Library/Application Support/BeneRep",
    "~/Library/Caches/com.benerep.desktop",
    "~/Library/Preferences/com.benerep.desktop.plist",
    "~/Library/Saved Application State/com.benerep.desktop.savedState",
  ]
end
