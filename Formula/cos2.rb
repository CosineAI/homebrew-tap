# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1563"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1563/cos-darwin-arm64.zip"
      sha256 "bd6cfbd9c265271520ad9310c3edeb5b2847620536d2055735d9e866e2edb172"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1563/cos-linux-amd64-glibc2.35.zip"
      sha256 "0f3f529e2d00daa8b6c146b730063617ccd8fed771aaaf75d5aa7c72376df713"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1563/cos-linux-arm64.zip"
      sha256 "0000f3ac6a6fa098fd28c6d4a88874c3fe28fcf7a345097131de6ff32328fb2d"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
