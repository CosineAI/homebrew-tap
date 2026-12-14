# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1616"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1616/cos-darwin-arm64.zip"
      sha256 "2bcfe32c16f612c11cd90c8ef0d46b6a62da0c1aa23fc4d62ec2e8cde0005333"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1616/cos-linux-amd64-glibc2.35.zip"
      sha256 "654648ee2d64f6d5444611c6bd08d7228bb1ab68b3537b81b1ac8c913ab1e0de"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1616/cos-linux-arm64.zip"
      sha256 "53b9487b0e253dce3d86fa8ebe02a9ccb974268284b26520b2671210ece4357c"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
