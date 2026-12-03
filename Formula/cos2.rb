# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1562"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1562/cos-darwin-arm64.zip"
      sha256 "f335f0a7e176387499c714215629a221a192651ea5d4c3a1c1061e12ef813e79"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1562/cos-linux-amd64-glibc2.35.zip"
      sha256 "bbab67d570b01236ec90a10690fd4e2c7f9c8a7c07f8fb55b6ec00cbc276a006"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1562/cos-linux-arm64.zip"
      sha256 "bc52bcfa6d9ac71fc2bcd66cafe8841d0d29d0cfce9649b6aaa5209d69095895"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
