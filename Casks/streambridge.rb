cask "streambridge" do
  version "3.8.0"
  sha256 "741fdf4f2b977729654419d6da47b02076a8c35178c2e7f73daeff767ea5361a"

  url "https://streambridgeforplex.com/download/StreamBridge-#{version}.zip"
  name "StreamBridge for Plex"
  desc "Browse Stremio catalogs and watchlists as Plex collections via debrid"
  homepage "https://streambridgeforplex.com/"

  livecheck do
    url "https://streambridgeforplex.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "StreamBridge.app"
end
