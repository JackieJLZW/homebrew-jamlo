cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.0"
  sha256 arm:   "d1bd6f2a410a753795fa0d18761cff5b351b9ac01fd4f64940cf232da2c32daa",
         intel: "565fe0c41c87ae091b5e161220aa01c8fc81a3bfaa267601461285a5f63ac484"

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
