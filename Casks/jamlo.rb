cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "f5a20752ce628f5f1e9c0258b3d3f768ea1b932fdda1fb1dfdada991a17d29ad",
         intel: "dfa5e39467b3d8a99d8acb964ad7ede293ab91d7ff31b97cddc5b2d2f2a33374"

  url "https://cdn.jamlo.app/releases/v#{version}/Jamlo_#{version}_#{arch}.dmg",
      verified: "cdn.jamlo.app/releases/"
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
  depends_on macos: ">= :ventura"

  app "Jamlo.app"

  zap trash: [
    "~/Library/Application Support/com.jianlanzhiwei.jamlo",
    "~/Library/Caches/com.jianlanzhiwei.jamlo",
    "~/Library/Preferences/com.jianlanzhiwei.jamlo.plist",
    "~/Library/Saved Application State/com.jianlanzhiwei.jamlo.savedState",
  ]
end
