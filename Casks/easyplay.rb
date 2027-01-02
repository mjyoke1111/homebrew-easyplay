cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.18.0"
  sha256 arm:   "28332a069a18974c641eb5fb14cf62419bc6468384d6c02f4921f88fc4b587e5",
         intel: "4f5fa2ece5415d1e24c3ff4b45ca25858a81f9362ab9ccefb17ec395a69e55bc"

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
