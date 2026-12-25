cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "3a42dc3e9e085398e23f7c375539a3c00e08863c15bbed53170502c418cf6ff0",
         intel: "dbfc717050d98055d368ffe3d73d100a49076fb5981ac8a44a8a43c7b4f3e78f"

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
