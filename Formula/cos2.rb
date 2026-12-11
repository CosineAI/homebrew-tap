# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1604"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1604/cos-darwin-arm64.zip"
      sha256 "9662bcc5797ec1a6da9bcf242b38e8c0f19b815018f0c0080cf6033d08193542"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1604/cos-linux-amd64-glibc2.35.zip"
      sha256 "565de79cf84f3ddbd85e4a26e6507553f8ad9ca297c560aa38739186de428923"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1604/cos-linux-arm64.zip"
      sha256 "435551e36755af55e9aff46d3222e7b8e480824c4c41ba76de7f8383b8fcae72"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
