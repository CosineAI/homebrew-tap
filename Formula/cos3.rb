# typed: false
# frozen_string_literal: true

# Written by cos-platform's release workflow (tools/release/cos3-formula.sh).
# Don't edit by hand: the next release replaces it.
class Cos3 < Formula
  desc "Cosine agent in your terminal: cos-core and the cos TUI in one binary"
  homepage "https://cosine.sh"

  on_macos do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.11/cos3_v3.0.0-beta.11_darwin_arm64.tar.gz"
      sha256 "4743889ffc8e8001c010ac1345cbfdc6ededed85b52fff2f7c6dd3298ff0fa96"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.11/cos3_v3.0.0-beta.11_darwin_amd64.tar.gz"
      sha256 "065d0424564b5176420b836716327a03fa47c596129a0d8cf9ee9ae2edfb2f4c"
    end
  end

  on_linux do
    on_arm do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.11/cos3_v3.0.0-beta.11_linux_arm64.tar.gz"
      sha256 "e40d0de911c09ba92745c99bb198447d21eee68819d0429507a9cb560e92c4b4"
    end
    on_intel do
      url "https://software.cosine.sh/cos3/release/v3.0.0-beta.11/cos3_v3.0.0-beta.11_linux_amd64.tar.gz"
      sha256 "824db7dcdf931565bafc71627b4b39e100d7a397b40dbdb6b9b6bd1611b65f03"
    end
  end

  def install
    bin.install "cos3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cos3 version")
  end
end
