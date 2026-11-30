# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1539"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1539/cos-darwin-arm64.zip"
      sha256 "725fa088fea122abfc94f908fd996753273a3ef9866aafbdad11a27aea108042"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1539/cos-linux-amd64-glibc2.35.zip"
      sha256 "7e550bd16f9d64573b5298e6397f1a4ad1416b74673881f0400781d961f9ff34"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1539/cos-linux-arm64.zip"
      sha256 "901ca631c940418f3f4d2d7d34d2a9d43ce9ea517a63eb3e4ff34e14cc43b88d"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
