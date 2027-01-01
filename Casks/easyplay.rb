cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.14.0"
  sha256 arm:   "ab4c3fda103e60224742abbc19920d32f5a58eac1ac3cc0f3a512e866e435cb7",
         intel: "107aedb8f2495eb3d60745e2cf6ac991913673f8aa57f2b41b8089723b82561e"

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
