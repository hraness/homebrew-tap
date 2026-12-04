# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/684e1c4391ada4eed6ba6c2d61864917b793000454e9bc5335b3f8d792b1bfd3/oh-router-v0.1.40-aarch64-apple-darwin.tar.gz"
  sha256 "684e1c4391ada4eed6ba6c2d61864917b793000454e9bc5335b3f8d792b1bfd3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/d39d80428cf2a708beb0d9bb08b004fd6907aa7aa9aea73bc08f9f0a41382b9c/oh-router-v0.1.40-x86_64-apple-darwin.tar.gz"
      sha256 "d39d80428cf2a708beb0d9bb08b004fd6907aa7aa9aea73bc08f9f0a41382b9c"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/3ae90981d0d588cb9501d90c1dfc6b3bf49c7f1f5a7f2b52ec074b4359b36492/oh-router-v0.1.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ae90981d0d588cb9501d90c1dfc6b3bf49c7f1f5a7f2b52ec074b4359b36492"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/aa6b7df4b9a18171f0e451e6eba076828b9fa7391703a8b0ed1571fd02ba7423/oh-router-v0.1.40-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa6b7df4b9a18171f0e451e6eba076828b9fa7391703a8b0ed1571fd02ba7423"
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
