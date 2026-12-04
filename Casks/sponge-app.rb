cask "sponge-app" do
  version "2.4.2"
  sha256 "eb7772a060e967cd27439c8db4e61b7614f415fe7a7323ec367759480e70ad3c"

  url "https://sponge.computer/downloads/eb7772a060e967cd27439c8db4e61b7614f415fe7a7323ec367759480e70ad3c/Sponge-#{version}.zip"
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
