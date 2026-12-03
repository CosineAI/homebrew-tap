# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1566"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1566/cos-darwin-arm64.zip"
      sha256 "e8c0ddcf234d3709a7e6108dbbbc72be6a688276ac9c09fc95d6d03cc78d2f5e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1566/cos-linux-amd64-glibc2.35.zip"
      sha256 "3f7f5434dec35574a549e7374f37b36da30e784196d5d50c66a6edff936ae55c"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1566/cos-linux-arm64.zip"
      sha256 "6c2bbe95e05e16f824f7205427cd340272699ca4ff9a8a2ab0f919fb270cd209"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
