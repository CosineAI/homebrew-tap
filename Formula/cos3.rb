# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.1/cos3_v3.0.0-beta.1_darwin_arm64.tar.gz"
      sha256 "d6396bb0629247c2f05eb6614aad28df3765e288291dd12dd64fb6f6e9804482"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.1/cos3_v3.0.0-beta.1_darwin_amd64.tar.gz"
      sha256 "672f0d1c7b8a2226eec202e436899cfe52da78f65677d759f1ea2fa2a511c2f4"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.1/cos3_v3.0.0-beta.1_linux_arm64.tar.gz"
      sha256 "2b997911981c920c8bfb27fc51f237260ee4678a0fe5af0b584b0d98ab83b8a4"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.1/cos3_v3.0.0-beta.1_linux_amd64.tar.gz"
      sha256 "42b41cc3184c7bd351d4378755d22e7979a5729bf455e4714e8b2a405bdd62df"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
