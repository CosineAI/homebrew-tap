# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1612"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1612/cos-darwin-arm64.zip"
      sha256 "27c760cec925cb60df5fd8a26b9fc9e3a182c5c8e365e8545577ff9713da8110"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1612/cos-linux-amd64-glibc2.35.zip"
      sha256 "9c8249a34481a1bec5dcf7f9ed5b50e8ca7b5c4e69d6afc2d32f038667a997dc"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1612/cos-linux-arm64.zip"
      sha256 "7a1a0d9299a8b8e46a1874b86a8b8de0cc1f6cd6aec50becbb86fc2e052f87fe"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
