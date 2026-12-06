cask "zofle" do
  version "1.8"
  sha256 "8773b24251bab2c3a54844b166d5899e08f00338d48d807461591126e339cf44"

  url "https://zofle.com/downloads/Zofle-#{version}.dmg"
  name "Zofle"
  desc "Disk cleanup and file finder"
  homepage "https://zofle.com/"

  livecheck do
    url :homepage
    regex(/Zofle[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: ">= :sonoma"

  app "Zofle.app"

  zap trash: [
    "~/Library/Application Scripts/com.biz59.zofle",
    "~/Library/Containers/com.biz59.zofle",
  ]
end
