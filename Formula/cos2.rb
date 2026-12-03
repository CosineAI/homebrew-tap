# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1569"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1569/cos-darwin-arm64.zip"
      sha256 "ba2f97cf3ceb2de8d7d12db1b285a58670d99148fe5c8a83ce0518fb9ed2acb4"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1569/cos-linux-amd64-glibc2.35.zip"
      sha256 "faa392961026ffcbeff6913352d4d71daee551c2ec8b02b087b3a7ab946bdc15"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1569/cos-linux-arm64.zip"
      sha256 "469b411db577a3341926b8d9223d04efca2a39d0d82d09a4ae145a89cf768ccf"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
