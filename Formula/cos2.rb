# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1572"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1572/cos-darwin-arm64.zip"
      sha256 "970d232fd658b09e8194ae171d6651aa0a3e5da0340575d71097d1a1ad6e2c68"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1572/cos-linux-amd64-glibc2.35.zip"
      sha256 "92780c5112510eb37ed4787ce6f8dfeeb054400a9d34a6273b8a5f54b6d8d726"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1572/cos-linux-arm64.zip"
      sha256 "7357591366a52f4092765f5cad7ea0d03157e7bc5df784127fa88d7fb7034c18"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
