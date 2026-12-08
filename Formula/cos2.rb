# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1596"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1596/cos-darwin-arm64.zip"
      sha256 "b9b145733633db52add1e7926cfaab30a37e74218b005cd004080bd090a49e95"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1596/cos-linux-amd64-glibc2.35.zip"
      sha256 "ae3cf795bf93d943aa44491cc6f2b9936be619ebf3dcb9cdb610a13063ceb545"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1596/cos-linux-arm64.zip"
      sha256 "c16fc63927d6357ab5df0fb0f0b9fd8917ce551bdbb19ade99365c1543ababa2"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
