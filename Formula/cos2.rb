# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1610"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1610/cos-darwin-arm64.zip"
      sha256 "68f2e90a3c8144e9e62530c7fef9f2a71c606ca9842dd1737cf2dd961a15e2db"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1610/cos-linux-amd64-glibc2.35.zip"
      sha256 "65cc409a12fed71f9c1e451f8ba04769f88a4d382a8af0420bd642bfa389b70d"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1610/cos-linux-arm64.zip"
      sha256 "50edeac025ea24901df94d02448d61f0ae66b910b26f6db0da245e131bfe2c76"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
