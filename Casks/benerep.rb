cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "232147753595db5fe8203ee3b365ea1fa4c4ea413afeb362d913c936fbff49af",
         intel: "7b08d9fde6324490ac1d40f1258e0504f7e6baa2e23ad730b2ee3717d301b3f7"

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
