cask "pilotbase" do
  arch arm: "arm64", intel: "x64"

  version "3.0.0-beta13"
  sha256 arm:   "b6d98f840ef43c9bc018ae956e381a85d952ee186daba0337d23333f9ab90700",
         intel: "7730819b023d551de77d06925b822372e2e77c8339b7085d0ab2154353b412a1"

  url "https://github.com/icedsg/pilotbase/releases/download/v#{version}/Pilotbase-#{version}-mac-#{arch}.dmg",
      verified: "github.com/icedsg/pilotbase/"
  name "Pilotbase"
  desc "Database client"
  homepage "https://pilotbase.pro/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+\d*)?)$/i)
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Pilotbase.app"

  zap trash: [
    "~/Library/Application Support/Pilotbase",
    "~/Library/Logs/Pilotbase",
    "~/Library/Preferences/com.pilotbase.desktop.plist",
    "~/Library/Saved Application State/com.pilotbase.desktop.savedState",
  ]
end
