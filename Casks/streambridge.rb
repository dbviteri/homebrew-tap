cask "streambridge" do
  version "3.8.2"
  sha256 "02af82481a2f08e5d71c429dfc9ef9c61184e81a01de73fb428136b0cfa9014a"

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
