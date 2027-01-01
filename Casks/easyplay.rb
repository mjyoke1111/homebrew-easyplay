cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.15.0"
  sha256 arm:   "5952127f6130012dacffc21fbb9c94b293429d3e65aa902277dafd4384be6aab",
         intel: "b578610ea9029b354d31b976e73e90d3c159f69c758749121417471d5def9de0"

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
