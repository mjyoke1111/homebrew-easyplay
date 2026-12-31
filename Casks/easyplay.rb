cask "easyplay" do
  arch arm: "arm64", intel: "x64"

  version "3.11.0"
  sha256 arm:   "e72a061b15491d368b5c1a7e22ab6a441d06e5bc9e2120fb5f6b32a83ee120c1",
         intel: "02a5c9f9e44ca1c4270ec01a6a5bfef37994da46baaf392d9e9d3da94e8a85a4"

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
