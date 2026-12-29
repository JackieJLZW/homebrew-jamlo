cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "8387ff47caf89f5a75d193195603dcf8df10cc89f313231d43eabdd408b84ce7",
         intel: "49ed8cb396a11198ed34522c81f008de600a37f97cd842d43fe21758462ee121"

  url "https://cdn.jamlo.app/releases/v#{version}/Jamlo_#{version}_#{arch}.dmg"
  name "Jamlo"
  desc "Offline music speed & pitch changer, 6-stem AI, live chords & guitar/bass TAB"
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
