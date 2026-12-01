# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/c3b461e6e488d7704c6bf73d788b88acd57d366748ad5a76bab37fb94b9bdc53/oh-router-v0.1.31-aarch64-apple-darwin.tar.gz"
  sha256 "c3b461e6e488d7704c6bf73d788b88acd57d366748ad5a76bab37fb94b9bdc53"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/dc60ba223b949472c80c6acd8c02865ffdcc4096568db8c09fe1c3776f3a31fa/oh-router-v0.1.31-x86_64-apple-darwin.tar.gz"
      sha256 "dc60ba223b949472c80c6acd8c02865ffdcc4096568db8c09fe1c3776f3a31fa"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/65192db773726f92709107b573c2c5c6eee1de220b5853cda27e7e830073fec7/oh-router-v0.1.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65192db773726f92709107b573c2c5c6eee1de220b5853cda27e7e830073fec7"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/cc4eaddf48965d94c66eb434bd6b56e3bb3e5aaeeab3e71f08d83d65a7b2aa59/oh-router-v0.1.31-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc4eaddf48965d94c66eb434bd6b56e3bb3e5aaeeab3e71f08d83d65a7b2aa59"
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
