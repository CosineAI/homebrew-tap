# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1623"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1623/cos-darwin-arm64.zip"
      sha256 "12914f5793e24ecc75b33bb4d0a0dcacca7c1d1be1e5df6907a546978528ddd4"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1623/cos-linux-amd64-glibc2.35.zip"
      sha256 "563ce8068c7681f52037b38683a3937894287f1bc7bc081a02fb1248b11ff2b5"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1623/cos-linux-arm64.zip"
      sha256 "8979971953ed86089fa29241579eecd72ad971165c77758fca7eef927e0fb99c"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
