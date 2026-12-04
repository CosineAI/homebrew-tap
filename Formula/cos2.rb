# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1573"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1573/cos-darwin-arm64.zip"
      sha256 "2585d35c37cfd320016a4f2e79a986596da8b8b4594b1d7c0675b04c5321aa61"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1573/cos-linux-amd64-glibc2.35.zip"
      sha256 "1a6823144c90377aee612e76b2bfa504211afa28b298421e745ff6895887194a"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1573/cos-linux-arm64.zip"
      sha256 "331d08735150ff8e03c7c7b72c5056724d1990337513f2d8e9d1966fdd309341"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
