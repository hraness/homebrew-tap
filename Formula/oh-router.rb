# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/2315088a4beebd4354fafa7192883ad829c5953d32ae710bff8add819bebb804/oh-router-v0.1.36-aarch64-apple-darwin.tar.gz"
  sha256 "2315088a4beebd4354fafa7192883ad829c5953d32ae710bff8add819bebb804"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/a910784a9c7e585cadffd73c519d368bc05e89e84da51b2b2474343d9a6b12db/oh-router-v0.1.36-x86_64-apple-darwin.tar.gz"
      sha256 "a910784a9c7e585cadffd73c519d368bc05e89e84da51b2b2474343d9a6b12db"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/83526ff604d855e5361ef1551c40da65e8a4c73e1805c1a4ec3bb05e6cfd0c01/oh-router-v0.1.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83526ff604d855e5361ef1551c40da65e8a4c73e1805c1a4ec3bb05e6cfd0c01"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/f076bc291cd208a35fd831b44c49712471e92e62f05cecba6cbdaf5e04f5bfb0/oh-router-v0.1.36-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f076bc291cd208a35fd831b44c49712471e92e62f05cecba6cbdaf5e04f5bfb0"
    end
  end

  def install
    %w[oh-router ohd oh-holder].each do |tool|
      found = Dir.glob("**/#{tool}").find { |path| File.file?(path) }
      odie "release archive did not contain #{tool}" if found.nil?
      bin.install found => tool
    end
  end

  test do
    assert_match "oh-router #{version}", shell_output("#{bin}/oh-router --version")
  end
end
