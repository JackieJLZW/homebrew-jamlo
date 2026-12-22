cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "9732e3f55b63a8df9745962db290645833088b648ad2600fd4f22011bcfe985c",
         intel: "85ea46b952eb9496362f7cef4db2cc022d8d5c6717cf1a479ad666af2ec3e686"

  url "https://cdn.jamlo.app/releases/v#{version}/Jamlo_#{version}_#{arch}.dmg"
  name "Jamlo"
  desc "Offline music speed & pitch changer, 4-stem AI separator, and A-B loop studio"
  homepage "https://jamlo.app/"

  livecheck do
    url "https://cdn.jamlo.app/releases/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Jamlo.app"

  zap trash: [
    "~/Library/Application Support/com.jianlanzhiwei.jamlo",
    "~/Library/Caches/com.jianlanzhiwei.jamlo",
    "~/Library/Preferences/com.jianlanzhiwei.jamlo.plist",
    "~/Library/Saved Application State/com.jianlanzhiwei.jamlo.savedState",
  ]
end
