# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1620"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1620/cos-darwin-arm64.zip"
      sha256 "096c38dde9d864d7a03765f840c05b261ea1dbc483a93708c78709c573bd9cf0"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1620/cos-linux-amd64-glibc2.35.zip"
      sha256 "fc7dd191f5d9bc6cebc19400293efeb69936b0f5c3c1cfe3de245f36211c9b99"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1620/cos-linux-arm64.zip"
      sha256 "e72907c4a663881a44d62408b2545c0809cee582b757b2c0d8033e6fda342059"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
