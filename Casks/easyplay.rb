cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.16.0"
  sha256 arm:   "e81b4657fc7f5129c0f6362de9a95ce62cf3f3f8ae99f3cc0ee0ed8b1b83a91b",
         intel: "10760e3369c306ebb44e7998409b3322dbb0eb4fa6cb7563d860e754a954ca28"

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
