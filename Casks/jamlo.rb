cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.8.4"
  sha256 arm:   "1cd34eedd6a90f7ac58312973a041e48f143a20295a8561235fbca20e606fab4",
         intel: "46cab105edf46ebba216ecf22bd3a8e6f02e2aec554d2951e788b64483aa570c"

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
