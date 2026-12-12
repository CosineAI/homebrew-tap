# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.9/cos3_v3.0.0-beta.9_darwin_arm64.tar.gz"
      sha256 "450497b224621311ae009850f0456c41fad88b700341209184d2bcc24603c65b"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.9/cos3_v3.0.0-beta.9_darwin_amd64.tar.gz"
      sha256 "a933b20746a0b648c3ccc85041148af88d2e08d959d8a6a3873012d71e156849"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.9/cos3_v3.0.0-beta.9_linux_arm64.tar.gz"
      sha256 "09fc497c373f8ca4eaac140b5078d6c611c6c219e740753f0a55a1fb928124b1"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.9/cos3_v3.0.0-beta.9_linux_amd64.tar.gz"
      sha256 "afe612d30c534ad58ef9ad0e6431ce2705fd23c3ab6b9285f3f5d8de4c1b8cd3"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
