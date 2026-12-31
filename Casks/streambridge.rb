cask "streambridge" do
  version "3.8.1"
  sha256 "03ec88f1580e8745c6f796cd38edddd15c48dfe0a6ec878b07411840eb916aea"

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
