cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.9.0"
  sha256 arm:   "ccec3fd5f8c500623372ae57d6e0572900906d7eb518ec5e8cf5df1f60312cab",
         intel: "761f599e2c69b50d98409b6b66b6d8135777e7af6c9b03ed7986cbaee8d9cdd4"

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
