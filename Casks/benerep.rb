cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.7"
  sha256 arm:   "fa3d499ce2396733ceed1586796b21dadcab725b94838e9c5d17b642c048a7ac",
         intel: "523dad8528d438a37b6ae3d54e6e5e20bd3703c20fbfb37b8637a472299b5f66"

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
