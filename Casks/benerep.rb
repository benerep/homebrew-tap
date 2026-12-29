cask "benerep" do
  arch arm: "arm64", intel: "x64"

  version "1.0.5"
  sha256 arm:   "dc256663a3981d643456a7182b6bf824454ec3242c840e531c99b3e287be622e",
         intel: "b3ba3dea82f5f5e8a102d52b588d496d4af13122be3023e668d93f4df26a5ea4"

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
