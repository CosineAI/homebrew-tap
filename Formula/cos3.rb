# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.16/cos3_v3.0.0-beta.16_darwin_arm64.tar.gz"
      sha256 "5c9aa316fc83e8310086322b7bac74f849fb098b8ae55b6c042635cea24410d4"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.16/cos3_v3.0.0-beta.16_darwin_amd64.tar.gz"
      sha256 "fcd6816dfb2c846696b139ce49f3468020e933b076efa28577eaa4b5bff7d422"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.16/cos3_v3.0.0-beta.16_linux_arm64.tar.gz"
      sha256 "e5829f66a26008e56c8775a9e4b90380eb6359e1b4a698d66f25af76e155332b"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.16/cos3_v3.0.0-beta.16_linux_amd64.tar.gz"
      sha256 "d400fa6b6434e35e3af1f5e7c3279e4818260c23b7f0d3c71f3b8eb22655dc04"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
