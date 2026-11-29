# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/3050a0b73df598b3cfd2d7b8014a20fcde14fe9272549ab086c00161f926aec6/oh-router-v0.1.25-aarch64-apple-darwin.tar.gz"
  sha256 "3050a0b73df598b3cfd2d7b8014a20fcde14fe9272549ab086c00161f926aec6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/60815526f4c60041bba14050b8a36f1926472e1beb89dd27739da8e3bb059d41/oh-router-v0.1.25-x86_64-apple-darwin.tar.gz"
      sha256 "60815526f4c60041bba14050b8a36f1926472e1beb89dd27739da8e3bb059d41"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/49245d020eec9ef4ab269a3850bf34ad17a024680a8f93e193dc1f82c72f8298/oh-router-v0.1.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49245d020eec9ef4ab269a3850bf34ad17a024680a8f93e193dc1f82c72f8298"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/8b1f35cd10ac22327f0d0891df6eca43e8b8f6846ef735edc2101c5ea24e83bb/oh-router-v0.1.25-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b1f35cd10ac22327f0d0891df6eca43e8b8f6846ef735edc2101c5ea24e83bb"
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
