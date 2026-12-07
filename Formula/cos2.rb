# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1595"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1595/cos-darwin-arm64.zip"
      sha256 "3a2718e5afd24719c548d8f6fdc20f48ef81b71c3a17342bfb97a07ce3e54ba0"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1595/cos-linux-amd64-glibc2.35.zip"
      sha256 "7b8f5256ffe7f7cbffbcf426c70ac2dd6456628e5f7e133969269e1f51c2410a"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1595/cos-linux-arm64.zip"
      sha256 "93937312880ddc2abf95286513a6b4d8635b0ce33f45959f90ed4b6bab6f2cb4"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
