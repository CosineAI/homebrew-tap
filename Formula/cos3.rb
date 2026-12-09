# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.3/cos3_v3.0.0-beta.3_darwin_arm64.tar.gz"
      sha256 "881c954a7a73fd73e4c5367e7c00482994f767713766d4ea0da32a8765c33e98"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.3/cos3_v3.0.0-beta.3_darwin_amd64.tar.gz"
      sha256 "2e91c9e5bdcbc03e01912838169bf7e1f052114d4d76c6472773e6a7994b915d"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.3/cos3_v3.0.0-beta.3_linux_arm64.tar.gz"
      sha256 "e9e57c2db98acc2c295c3b3decae891f339242ba08a4d1bffa1654246a5ad85a"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.3/cos3_v3.0.0-beta.3_linux_amd64.tar.gz"
      sha256 "a1b0bf0fca180a0be1f9d9caab2da3d5827151b74c5aebb8b6707b1483cb3cb3"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
