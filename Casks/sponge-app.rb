cask "sponge-app" do
  version "2.0.0"
  sha256 "4b60d87f55611fa1af49e52c53ff4692c12b86c0980128b3b54854ee6fc8715b"

  url "https://sponge.computer/downloads/4b60d87f55611fa1af49e52c53ff4692c12b86c0980128b3b54854ee6fc8715b/Sponge-#{version}.zip"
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
