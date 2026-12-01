# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1541"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1541/cos-darwin-arm64.zip"
      sha256 "6b9e754aa122963226bdb755875626735dffb47347341735dc5c6f6fc7e7ba19"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1541/cos-linux-amd64-glibc2.35.zip"
      sha256 "9ddcd0bfbd3a96a34baf214a33da54a6fdcf9b663bb42066b924c6f909bb4aab"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1541/cos-linux-arm64.zip"
      sha256 "687f0546cc11d62c0128f4ac247267bbc57e3fccdb5dfb10fcb903858d04b7be"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
