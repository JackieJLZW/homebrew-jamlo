cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.1"
  sha256 arm:   "5da1ad04e49d1f33a54a4c05ac7889ec4c58c3013e4709e5a24ab141fc022d9f",
         intel: "223c100344898a1a2429d211d401853fb6c67edcbebd7226e23bd29635f7858e"

  url "https://cdn.jamlo.app/releases/v#{version}/Jamlo_#{version}_#{arch}.dmg"
  name "Jamlo"
  desc "Offline music speed & pitch changer, 6-stem AI separator, live piano & guitar chords, and A-B loop studio"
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
