# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1553"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1553/cos-darwin-arm64.zip"
      sha256 "f8921b99aae58f4226d5675a305cbaf247558ffc4b3af17a3286f6afd5c86833"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1553/cos-linux-amd64-glibc2.35.zip"
      sha256 "2fc6a2e8e798fcb9db236895caa6c9155111e3f9aa6bd6a8a9f291916c8d9810"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1553/cos-linux-arm64.zip"
      sha256 "929ac2d288d84c3bc2be8365fe92a56079b55b9546dc4e476de1a1a6112b0fce"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
