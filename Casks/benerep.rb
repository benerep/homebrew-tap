cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.3.4"
  sha256 arm:   "a4d453740ea24bcb23dd6c0d211987e30c683289ddf2305bc4b3b10dc1b9f983",
         intel: "0efc96ce4d35fa0ed8ea55c432f68c35ae83bf38eda5f7dae1e4f830d621f285"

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
