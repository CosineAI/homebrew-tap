# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1592"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1592/cos-darwin-arm64.zip"
      sha256 "7efbf2a95b9e7d505de5f92eb54ebf00e3c1208d4d289d9fd0dfa646508297e6"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1592/cos-linux-amd64-glibc2.35.zip"
      sha256 "ac1bd115356db2874590fd21dbc2f9815005e74df23b3c1fe824e0b214265a99"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1592/cos-linux-arm64.zip"
      sha256 "bbc1de1faba0b0d7b6f46ff0ca0e7283bcc12ec78f06e9a7263946ccf561deb1"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
