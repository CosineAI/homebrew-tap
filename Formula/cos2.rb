# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1586"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1586/cos-darwin-arm64.zip"
      sha256 "fef8c4a51b0a24c0fbc8d0a3532546b0fdce15d5ec60691762cc2dd9d553e584"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1586/cos-linux-amd64-glibc2.35.zip"
      sha256 "69d8631ce9d0e8eb2072e240c8b3c526c06634529d3133bec082139fbf4e230b"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1586/cos-linux-arm64.zip"
      sha256 "01d1c5a15e51597d0664d76b22cab6db10a482556ba4722358923965a9a1ab93"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
