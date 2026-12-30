cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.6"
  sha256 arm:   "ac578b28c9b7e8bb4654217688f677b34a336791e9a53ea0b6ba4fb6af8f74e5",
         intel: "6892818eaa7827fda1fb4fd9d418f16efcd2d256feae550d352ad3fe68b2c99c"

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
