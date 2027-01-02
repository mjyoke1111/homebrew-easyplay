cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.17.0"
  sha256 arm:   "dd3f17f793293102cdaf87bb2b5bb8e036d93dfb30eb784995c7badb5f7a617a",
         intel: "7b8e85f69293c6940e3ca0d45092904a2d4df179b6f783edeec17bd713f34544"

  url "https://github.com/mjyoke1111/EasyPlay/releases/download/v#{version}/easyPLAY-#{version}-mac-#{arch}.dmg"
  name "easyPLAY"
  desc "Multi-platform open-source cinema media player, Stremio/Nuvio addon engine and IPTV"
  homepage "https://github.com/mjyoke1111/EasyPlay"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "easyPLAY.app"

  zap trash: [
    "~/Library/Application Support/easyPLAY",
    "~/Library/Caches/app.easyplay.desktop",
    "~/Library/Caches/app.easyplay.desktop.ShipIt",
    "~/Library/Preferences/app.easyplay.desktop.plist",
    "~/Library/Saved Application State/app.easyplay.desktop.savedState",
  ]
end
