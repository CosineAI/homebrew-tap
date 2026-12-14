# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1609"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1609/cos-darwin-arm64.zip"
      sha256 "b0613f5a0700016887330a5d054f8ff30c0ec2c47e0cf38288f2040a0d74f208"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1609/cos-linux-amd64-glibc2.35.zip"
      sha256 "e7d72a2c74a4804796f2ba75a052a3d0482c293bd07fba728808415b1cf52f8d"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1609/cos-linux-arm64.zip"
      sha256 "381e0100fcf43480b183321a34042e4da22ffc661f856067bcdba1df53384341"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
