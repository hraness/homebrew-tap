# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/e7adc926f54e9bf7438bebd3aaee62396cf997e74ddf3192aa21c88124e1009e/oh-router-v0.1.28-aarch64-apple-darwin.tar.gz"
  sha256 "e7adc926f54e9bf7438bebd3aaee62396cf997e74ddf3192aa21c88124e1009e"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/8cb9737a6b2f378d9124f2700dde30a3b4d314ecb34a8e75e3124607509a6c72/oh-router-v0.1.28-x86_64-apple-darwin.tar.gz"
      sha256 "8cb9737a6b2f378d9124f2700dde30a3b4d314ecb34a8e75e3124607509a6c72"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/39ec29d3c38bfdcfb16d0541476e85ceed81e44f1052488c72eaf09e290959f0/oh-router-v0.1.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39ec29d3c38bfdcfb16d0541476e85ceed81e44f1052488c72eaf09e290959f0"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/249663271c3c15fc5e94342d4ed8682259859cf7669016c68f12a31b8208dbc2/oh-router-v0.1.28-aarch64-unknown-linux-musl.tar.gz"
      sha256 "249663271c3c15fc5e94342d4ed8682259859cf7669016c68f12a31b8208dbc2"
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
