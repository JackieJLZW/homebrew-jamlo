cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.2"
  sha256 arm:   "07b8ebe07c381f57d64ca3fefdee41289dfd3e0f386497e8945deffc05eeb6d1",
         intel: "c6b0edb27a4021d0c4606942d31b555ec98b15b003b1efd24369b6e9d5cf51c7"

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
