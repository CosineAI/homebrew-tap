# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1598"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1598/cos-darwin-arm64.zip"
      sha256 "cae39e5059b84f310c20f7bc7a3206c5fb3211b2021adf662303acc5af1a4001"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1598/cos-linux-amd64-glibc2.35.zip"
      sha256 "fe034a8651c5c6f2e548d7005c6dc83d3ab3c981dcedbf5d86db5ca45d22fae3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1598/cos-linux-arm64.zip"
      sha256 "4c58df5709e72732aa16a0c36399fee83c9abaad50c09772687412dfcb1451b4"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
