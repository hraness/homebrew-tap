# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/346e92491a2f986946980bb0724fac9e01708387feaa7763058642e03e259a42/oh-router-v0.1.27-aarch64-apple-darwin.tar.gz"
  sha256 "346e92491a2f986946980bb0724fac9e01708387feaa7763058642e03e259a42"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/99a8303d5902ed31265971e4f5cbae82b65f6b03f75d4e91ec12052de3e37d12/oh-router-v0.1.27-x86_64-apple-darwin.tar.gz"
      sha256 "99a8303d5902ed31265971e4f5cbae82b65f6b03f75d4e91ec12052de3e37d12"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/ec59ebdec96dd0ac0cd94db10900c47572624689dc921937115cc2040835a9ea/oh-router-v0.1.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec59ebdec96dd0ac0cd94db10900c47572624689dc921937115cc2040835a9ea"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/b8c4c67d6bb796254ff7b285e00e136d625b4d1a6526b1446c407ed87fa3c3a2/oh-router-v0.1.27-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b8c4c67d6bb796254ff7b285e00e136d625b4d1a6526b1446c407ed87fa3c3a2"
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
