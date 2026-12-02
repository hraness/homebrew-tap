cask "sponge-app" do
  version "2.3.1"
  sha256 "782e630e7e0a0c9d92e98bf1f0b11dd325d9db4c3418c802652cc363da83fe01"

  url "https://sponge.computer/downloads/782e630e7e0a0c9d92e98bf1f0b11dd325d9db4c3418c802652cc363da83fe01/Sponge-#{version}.zip"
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
