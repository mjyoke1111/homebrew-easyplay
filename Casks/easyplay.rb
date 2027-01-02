cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.17.1"
  sha256 arm:   "0ced51995b04040a188f858d8f038c2120f903d3302974b4f01821e960ccb1dd",
         intel: "d11a5e4f5e7a34101a2478ddb1e15bb63ad1b79f62ce65f02434dbbca7a80570"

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
