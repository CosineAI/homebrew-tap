# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.14/cos3_v3.0.0-beta.14_darwin_arm64.tar.gz"
      sha256 "c335f27659cae4153e62b349608ebb23f3dd6787259de1626854ece6b2a24562"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.14/cos3_v3.0.0-beta.14_darwin_amd64.tar.gz"
      sha256 "e98df2133b9a772ebc19bddc818d64867094a601fe07e1b5ca99e2807f78267b"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.14/cos3_v3.0.0-beta.14_linux_arm64.tar.gz"
      sha256 "d20293d03827bf68690384b78b7d0204c61f2508f144cc37146ffe2639f5fa84"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.14/cos3_v3.0.0-beta.14_linux_amd64.tar.gz"
      sha256 "a9b0b3cfebfefa286a31f2e69abaf1f8f4b9f2bf7a7b7ff0eec03812d68bc115"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
