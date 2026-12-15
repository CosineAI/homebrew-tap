# typed: false
# frozen_string_literal: true

class Cos < Formula
  desc "The Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.36"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.36/cos-darwin-arm64.zip"
      sha256 "36b56f62d1250d12af516baf6dc3c5356ff555ec29aa836d662af25713aa4fa4"
      def install
        bin.install "cos"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.36/cos-linux-amd64-glibc2.35.zip"
      sha256 "092b6b4b9a01c4560b0b17b4e4552c9ff64c442f00a02f679b743326c5293230"
      def install
        bin.install "cos"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.36/cos-linux-arm64.zip"
      sha256 "fc1ec0c36b452873b531cbb835088ad359048d2996d7d56b0d890899a87839a8"
      def install
        bin.install "cos"
      end
    end
  end

end
