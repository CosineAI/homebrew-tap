# typed: false
# frozen_string_literal: true

class Cos < Formula
  desc "The Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "2.0.38"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.38/cos-darwin-arm64.zip"
      sha256 "97510ad21aff33c19221186c755592e108a1b7bb88e8ea089e88dd1c770d04f2"
      def install
        bin.install "cos"
        (prefix/"Resources").install "Cosine Computer Use.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/release/2.0.38/cos-linux-amd64-glibc2.35.zip"
      sha256 "e320e44dee52efd29e0321231cfb469c270828b4d0fdbe0b610b493a173bbe8a"
      def install
        bin.install "cos"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/release/2.0.38/cos-linux-arm64.zip"
      sha256 "5db029fe7b09c957948c6d77a62efd6cc2cefd486f3af6247674a6a3e43abdfe"
      def install
        bin.install "cos"
      end
    end
  end

end
