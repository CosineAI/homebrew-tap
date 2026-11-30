# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1533"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1533/cos-darwin-arm64.zip"
      sha256 "fcefb8e26bc0473bd4841965635c2a058a7e0a1cc3ecdcbc9e8ea7c9c07afb6c"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1533/cos-linux-amd64-glibc2.35.zip"
      sha256 "2684ca6fe45d6a6e9b19d0347f57fc3d2ee8e5d0a16bf5ec75dc4107930d47e0"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1533/cos-linux-arm64.zip"
      sha256 "826a1f6d8c639fbff699f9489732bcd65a24ef76279447e15dc606fe3d01a0f9"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
