cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "e0ad4f083e28ec8fd049785b6a80e652d857b687722a77358ca8105ab1b74103",
         intel: "bbf163417b59675cc4fd99f4d53ccb985287d8ca494fa17dffe39a3167e13c2b"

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
