# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1627"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1627/cos-darwin-arm64.zip"
      sha256 "2d849b2db068569acea9b2055286957ee2966d583e4bb9657a2eb6b5543e3c28"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1627/cos-linux-amd64-glibc2.35.zip"
      sha256 "f0b20968cf26977691886401768db1639abf6d590b6200b99069bd9a016114f6"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1627/cos-linux-arm64.zip"
      sha256 "aa2906ba240102ce45515b51325c4aa1d14a2c410adcb81e06c7e1bdba882e87"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
