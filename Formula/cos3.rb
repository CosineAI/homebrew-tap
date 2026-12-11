# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.8/cos3_v3.0.0-beta.8_darwin_arm64.tar.gz"
      sha256 "d85240022c716bc7c62a17bf2d4b52e9fd01fb5447ac9cf5c4bb496ece55d23d"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.8/cos3_v3.0.0-beta.8_darwin_amd64.tar.gz"
      sha256 "c5c21865bb862a01d1c6a95f023210697d2eb1735c1047ed5481e53857aa1464"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.8/cos3_v3.0.0-beta.8_linux_arm64.tar.gz"
      sha256 "c4dcbb12cc6ae2a5b749a18dd74cd2219996b8bfbe5261766b3c862028664683"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.8/cos3_v3.0.0-beta.8_linux_amd64.tar.gz"
      sha256 "030c88406fc1f3b6d76dca2e296c738ae0a3ea6b826292a3e257697bf3c87da9"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
