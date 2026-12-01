# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/cc4e9fdd47b550b4f927d28f83c5b0d2325d36d89298637080a0e0abe95a0c32/oh-router-v0.1.29-aarch64-apple-darwin.tar.gz"
  sha256 "cc4e9fdd47b550b4f927d28f83c5b0d2325d36d89298637080a0e0abe95a0c32"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/489ceb8513fd6ad1324e377656d319ed7fd1547b6848b08da36c0751ee4b2109/oh-router-v0.1.29-x86_64-apple-darwin.tar.gz"
      sha256 "489ceb8513fd6ad1324e377656d319ed7fd1547b6848b08da36c0751ee4b2109"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/fee69585e08afd226edcdb3dce1a8efc8ba4b7f8e9bd78dcc9250d789713d339/oh-router-v0.1.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fee69585e08afd226edcdb3dce1a8efc8ba4b7f8e9bd78dcc9250d789713d339"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/dff54d8eacc8bda331c90950de7a718ecbc6f1c13eef9ea4c68dc6c410053fe9/oh-router-v0.1.29-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dff54d8eacc8bda331c90950de7a718ecbc6f1c13eef9ea4c68dc6c410053fe9"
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
