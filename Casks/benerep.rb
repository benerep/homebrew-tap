cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "12bf3baa3b5e6d6fbf49889845b0879a2f4affe00292ef015a9ff357ccf792cb",
         intel: "ec111a014a92941b39ae881b79b92245bf33088237e05a63119ded3695cb96fd"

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
