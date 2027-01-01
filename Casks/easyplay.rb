cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.13.0"
  sha256 arm:   "9378bc0e153f3476387703c4e2c4ae4bcdb17db583ed9a0a24ad0d29879af15c",
         intel: "f4bc211b3d590f392dea57501144a6f7ef14b5f99773b46644e8355503afcc20"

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
