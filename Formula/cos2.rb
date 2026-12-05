# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1588"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1588/cos-darwin-arm64.zip"
      sha256 "93ed7d7d9349a84c3602ab3eacb2b7c699ee579448886b4bdcccdc668d2d9ab3"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1588/cos-linux-amd64-glibc2.35.zip"
      sha256 "7a560ccf4a84ae56965e4cd574260b3cebf219a1b2f97b43dfdd3e272d4f397e"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1588/cos-linux-arm64.zip"
      sha256 "3f837fb28638b3c07d8b3b06fec3f1b9e76d06cc9a415a4e97a1dbc9907b6dc3"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
