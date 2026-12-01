cask "sponge-app" do
  version "2.3.0"
  sha256 "9bdb00e04232c8b65672190a031f72c3a02157af18979771ab36f7605198754e"

  url "https://sponge.computer/downloads/9bdb00e04232c8b65672190a031f72c3a02157af18979771ab36f7605198754e/Sponge-#{version}.zip"
  name "Sponge"
  desc "Reading library with share-menu, menu bar and shortcut saving"
  homepage "https://sponge.computer/mac"

  livecheck do
    url "https://sponge.computer/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Sponge.app"
end
