cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.18.1"
  sha256 arm:   "22df55ce401404878eb012bbe749570ee5dbbd2f788a50fb742953f201f7a6d8",
         intel: "ed320a0b0f55cf2346ee351d73e0b65fa30ca7bb3d66dcf346cfb23cfe6fe520"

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
