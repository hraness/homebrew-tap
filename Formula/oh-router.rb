# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/38469a8fffb40dbaa1b8df7dd4037a64cc8124ac154d7cf7069e55b7bb4c1927/oh-router-v0.1.39-aarch64-apple-darwin.tar.gz"
  sha256 "38469a8fffb40dbaa1b8df7dd4037a64cc8124ac154d7cf7069e55b7bb4c1927"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/1fe96daeb1f0fc815b1c49a47c06416d8320a23436ede1ce19f9e2caae85f530/oh-router-v0.1.39-x86_64-apple-darwin.tar.gz"
      sha256 "1fe96daeb1f0fc815b1c49a47c06416d8320a23436ede1ce19f9e2caae85f530"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/1229724c70f592977afedf1ebcdfca9929e9b0aa167a69d90ff2603fe3f532cd/oh-router-v0.1.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1229724c70f592977afedf1ebcdfca9929e9b0aa167a69d90ff2603fe3f532cd"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/899b479b5ae821b322ac6fd72a1e19f82ef08f8d6523f655e4311cfdc25d3ae4/oh-router-v0.1.39-aarch64-unknown-linux-musl.tar.gz"
      sha256 "899b479b5ae821b322ac6fd72a1e19f82ef08f8d6523f655e4311cfdc25d3ae4"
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
