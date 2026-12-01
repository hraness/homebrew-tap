# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/6062855afa264563c8173b1913e12b3666462a2d14c8e0f67012ea598664eec7/oh-router-v0.1.30-aarch64-apple-darwin.tar.gz"
  sha256 "6062855afa264563c8173b1913e12b3666462a2d14c8e0f67012ea598664eec7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/9cbe3e148fa90b24510dbbd0d0068dbe60038eb6457388d27824a34c878bc54d/oh-router-v0.1.30-x86_64-apple-darwin.tar.gz"
      sha256 "9cbe3e148fa90b24510dbbd0d0068dbe60038eb6457388d27824a34c878bc54d"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/ac8a9bba05dec7a2d18904e382b684d9f5d3fd5183a19b21a924f6d9d9eb9d73/oh-router-v0.1.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac8a9bba05dec7a2d18904e382b684d9f5d3fd5183a19b21a924f6d9d9eb9d73"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/9368716e7398702ab40b7949853482909215892b08a99ecae48216d296ba022b/oh-router-v0.1.30-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9368716e7398702ab40b7949853482909215892b08a99ecae48216d296ba022b"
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
