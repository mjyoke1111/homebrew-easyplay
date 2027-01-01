cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.12.1"
  sha256 arm:   "9d3dbaad8a908b1ef2a46d7624657c0cbbd49449b27a2ca4e01fb6f01d078f7b",
         intel: "222dcf97fbf5f8a3216bda013aaa4d6499a730012882401d16fb1cdb74996c0d"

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
