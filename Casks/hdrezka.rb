cask "hdrezka" do
  version "1.5.1"
  sha256 "32307fa753d340d73c745d675416c21c119add44e7685813d8042e22b9ef24eb"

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
