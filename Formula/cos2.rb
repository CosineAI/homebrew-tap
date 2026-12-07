# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1590"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1590/cos-darwin-arm64.zip"
      sha256 "f6a6ca59c56a9098610951a25fef0aaceb0e43a9c9c9b6dbe8995087ac5dcb86"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1590/cos-linux-amd64-glibc2.35.zip"
      sha256 "0d4f9c68033d52cca0b6f09ebced95403ad1e5f192c6d3af4fe83444acb82623"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1590/cos-linux-arm64.zip"
      sha256 "5b08c44dd3054dd6d7fe51131ff5687eb015fc8f0931ed887021296e37c8a1ba"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
