# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1585"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1585/cos-darwin-arm64.zip"
      sha256 "f2979d12b80f1bd1da537743eed2e1cb9ea8c6df0d2cb1a5c0c276f7308a45c2"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1585/cos-linux-amd64-glibc2.35.zip"
      sha256 "1e25616ce6e929060df17c3c8651c9830598e47f9d4aee88aa92a0a941a46c71"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1585/cos-linux-arm64.zip"
      sha256 "56b2e7b3f2180ffd9d6616a368a6664bf3f748bd70b41d405ab24b97817a66fc"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
