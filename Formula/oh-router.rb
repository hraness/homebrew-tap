# frozen_string_literal: true

# Binary distribution of oh-router from immutable ohputer.com/router release archives.
# Regenerate checksums/versions with: node tools/oh-router-formula.mjs --refresh
class OhRouter < Formula
  desc "Session router, terminal safety guard and board worker for coding agents"
  homepage "https://ohputer.com/router"
  url "https://ohputer.com/router/downloads/044c096259b61026f313f4630346fc8b1b6a9dd69f470507f52b9e02a3618d99/oh-router-v0.1.19-aarch64-apple-darwin.tar.gz"
  sha256 "044c096259b61026f313f4630346fc8b1b6a9dd69f470507f52b9e02a3618d99"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://ohputer.com/router/downloads/9b9bbf314b57bd81a4979bf054cf265aaa9fed4ad52a02823d489e07614001df/oh-router-v0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "9b9bbf314b57bd81a4979bf054cf265aaa9fed4ad52a02823d489e07614001df"
    end
  end

  on_linux do
    on_intel do
      url "https://ohputer.com/router/downloads/bbe1d6afa8f32a0c296b5f0f5b8836d994812ff1f7c7db2da0690be10fc39094/oh-router-v0.1.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbe1d6afa8f32a0c296b5f0f5b8836d994812ff1f7c7db2da0690be10fc39094"
    end
    on_arm do
      url "https://ohputer.com/router/downloads/458f3a2d354168c157741934bd7a9e771def0c930e88dc6823c16c7ba332d17e/oh-router-v0.1.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "458f3a2d354168c157741934bd7a9e771def0c930e88dc6823c16c7ba332d17e"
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
