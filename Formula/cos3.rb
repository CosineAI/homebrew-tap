# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.12/cos3_v3.0.0-beta.12_darwin_arm64.tar.gz"
      sha256 "5fea1ceac071ba7694c6f55a59900f87ff0d0fcbbd3597dbb60e49af08419933"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.12/cos3_v3.0.0-beta.12_darwin_amd64.tar.gz"
      sha256 "6126eb50e0eba84b79b55e564cc0d7bc45ff7f6475e158dff70c3a6f230af76b"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.12/cos3_v3.0.0-beta.12_linux_arm64.tar.gz"
      sha256 "5f7e0e683ca73d47730cddaf12477dac8143e363be0ecb84f8ad104531349694"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.12/cos3_v3.0.0-beta.12_linux_amd64.tar.gz"
      sha256 "75046c0a24d580566d51c3056a545507eef293ab2f7e9728f4d305a1408a8080"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
