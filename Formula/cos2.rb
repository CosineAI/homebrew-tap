# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1554"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1554/cos-darwin-arm64.zip"
      sha256 "e5d3be8f0e7d9e63f8f74810d915fff18ed05b8b9b158ce0c8f5d66cbc11fba6"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1554/cos-linux-amd64-glibc2.35.zip"
      sha256 "d54efe87c6997bffaf0ad90864d4b34c076939b9b22a977d38758017fc6200e2"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1554/cos-linux-arm64.zip"
      sha256 "cbf3ada2c6eb9a859f7149afcfed6ee18f6f05f9c2916eec7336dc52b6f9af3f"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
