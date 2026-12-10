# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1600"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1600/cos-darwin-arm64.zip"
      sha256 "af6f1f3e7b587001e6cdd06b92752e16ce84ee214559d193893ee5837cfafe3e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1600/cos-linux-amd64-glibc2.35.zip"
      sha256 "517799850e218b99fec15cb85cf92879620ca5e98a2a560199bd4983654ca2f7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1600/cos-linux-arm64.zip"
      sha256 "8b94cf3ecde21197683dc39359f28f76a99444b2da2f1b541e2c48762e5e9a33"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
