cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.8.3"
  sha256 arm:   "4e623767d35651158bb15cbff50ebc2a592b09ba57a9c00c001f18d153fde840",
         intel: "2541a8d9ea37087a5c8db43ff492e31808f018ed4dc11b9b4240c5c78eb9514c"

  url "https://cdn.jamlo.app/releases/v#{version}/Jamlo_#{version}_#{arch}.dmg"
  name "Jamlo"
  desc "Offline music speed & pitch changer, 6-stem AI, video slow-down, tuner & TAB"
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
