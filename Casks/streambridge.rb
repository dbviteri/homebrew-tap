cask "streambridge" do
  version "3.7.0"
  sha256 "947aea726d28d7bdd6dab65fc216253042a8eceb87083170e5aef921a8ee4743"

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
