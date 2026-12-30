cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.8.0"
  sha256 arm:   "7ebe660705fcb1b179e75b93648f4d0bb94ee95d9c5075c5f234faba243bde35",
         intel: "549b63c28632c6a32fc61d802a76abe6c8c0b759120360b60d786f32f1c046c2"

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
