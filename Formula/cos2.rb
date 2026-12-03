# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1568"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1568/cos-darwin-arm64.zip"
      sha256 "8606fbfc296ff7b2e0feb148d2b4d3b98a4395460b1eb14fddfff6d2dbdb75fa"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1568/cos-linux-amd64-glibc2.35.zip"
      sha256 "26d4801aeb86107c5a4ab8cc2a0007688376098665f5ef34ea31effcececb9f3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1568/cos-linux-arm64.zip"
      sha256 "c923da92bb89ff41901e09f7af5f55084206d9fef85f35549f357996f2d1b3fc"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
