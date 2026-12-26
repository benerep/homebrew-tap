cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "bdc0adcf25084a3bac8b1dea88ccf14b0b8628d83dadf4877a739eefdeabcb88",
         intel: "88679c280d232dbdbceb8635456cfc3927e925886e2bd85806f709daf4015cb4"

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
