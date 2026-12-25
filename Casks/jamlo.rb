cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "489a1ae5be21f1d72c7543b2d5d84307ba3608c86899a33209e90dbc9db979cc",
         intel: "76e7bcfaada53e9f9a60e9a1f9b7864ef192ee82e65c9a2cd84b77b6953b112a"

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
