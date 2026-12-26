cask "jamlo" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "8f1f1ed7d082c60fcc67ff0ffd6bc8d3958fa2b9fd5538ec594d6d1113b6477c",
         intel: "602a4653651e0cbe79a0edb2f56c33c0e1f4216c40da40c3e5b10b97af00a796"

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
