# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1629"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1629/cos-darwin-arm64.zip"
      sha256 "38b722a90542fe20e9b57d1deb1478e6ac33f2e4fe4b6d3c3dafd720e867fbb1"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1629/cos-linux-amd64-glibc2.35.zip"
      sha256 "29d30f072836e03a4b245085d55da0a157d3fdbc9d2bcd99439b06ddd742629f"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1629/cos-linux-arm64.zip"
      sha256 "ebe5551d4a71fe55439ee0b91ee4cdb2b4a277c60533783dfa591d3ba20bca3a"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
