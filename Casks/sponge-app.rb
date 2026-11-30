cask "sponge-app" do
  version "2.2.0"
  sha256 "f390a8f6dcff13d49b741c79438d1ac15e3538554462204a3407547dea4df1c0"

  url "https://sponge.computer/downloads/f390a8f6dcff13d49b741c79438d1ac15e3538554462204a3407547dea4df1c0/Sponge-#{version}.zip"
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
