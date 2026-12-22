cask "hdrezka" do
  version "1.5.0"
  sha256 "408f66d9933655cec2b230389bdb4c73bae6877f0858ec26dea68cf79812641b"

  url "https://github.com/skerjie/macRezka-releases/releases/download/v#{version}/HDRezka-#{version}.zip"
  name "HDRezka"
  desc "Unofficial native client for the HDrezka video site"
  homepage "https://github.com/skerjie/macRezka-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "HDRezka.app"

  zap trash: [
    "~/Library/Application Support/HDREZKA",
    "~/Library/Application Support/Logs/com.skerjie.macrezka",
    "~/Library/Application Support/skrjDiagnostics/com.skerjie.macrezka",
    "~/Library/Caches/com.skerjie.macrezka",
    "~/Library/HTTPStorages/com.skerjie.macrezka",
    "~/Library/Preferences/com.skerjie.macrezka.plist",
  ]
end
