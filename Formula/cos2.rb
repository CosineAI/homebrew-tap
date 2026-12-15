# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1621"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1621/cos-darwin-arm64.zip"
      sha256 "28233d688d37db5595737b1ff1a564e3b9f8adcf3557c436a38e37da88d5836f"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1621/cos-linux-amd64-glibc2.35.zip"
      sha256 "3375884e16e253043e0ecb4760ed4ae89fd50b85a2456d10fbb6b55b1f7b8d98"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1621/cos-linux-arm64.zip"
      sha256 "6e526b98371b7fcb4d374463c13aef1847e8d0af0fb4f00975f6a0f855cb8fad"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
