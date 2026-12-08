# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1597"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1597/cos-darwin-arm64.zip"
      sha256 "1ea38f69fac3e9c4cf20b7cea005cb5821d5d3c81e9bfe4cb890c18aca7c52cd"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1597/cos-linux-amd64-glibc2.35.zip"
      sha256 "f08a73cf8f6a99931dbea8d3a5bed0a5c205e684676f13c870809a4d63d8dbf2"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1597/cos-linux-arm64.zip"
      sha256 "f9ef06d363ff99cd3233dde3bd8be8a74fe205089cb10b21f746faaf30302cdb"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
