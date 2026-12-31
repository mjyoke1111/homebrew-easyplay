cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.10.0"
  sha256 arm:   "c6be1f6ae99696569d54d92ffa186ad33a563d5df0ec3f1c6c3e975c1fb63304",
         intel: "3d6b49fd15b13dd75d1b15f9401bcdd3e868cff990b98cafd3dacafc7b43bb83"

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
