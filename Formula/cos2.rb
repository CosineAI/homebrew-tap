# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1594"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1594/cos-darwin-arm64.zip"
      sha256 "91b9d3a420527bb08c0aa309e9536f85646265da0e1a53c7c69e6b7bbe84285e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1594/cos-linux-amd64-glibc2.35.zip"
      sha256 "8b33707fa2ea8a37c1f73a26e5122a53a4f1a37bb817ebf051b52b020d1406f5"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1594/cos-linux-arm64.zip"
      sha256 "c12db56bd59c6940fa698569bc62ed48b3ac66f6e908ce6c0b763d0a7ea9dc4e"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
