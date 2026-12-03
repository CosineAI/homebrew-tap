# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1557"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1557/cos-darwin-arm64.zip"
      sha256 "826e22404a4d2b309977177e4cf20bdaba5c1d6aa0d45b8eacef47888c160177"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1557/cos-linux-amd64-glibc2.35.zip"
      sha256 "04b02844a07ac4c7504a3f1e7a451bc5107f4f908c610a4cf4f81ba9309af82a"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1557/cos-linux-arm64.zip"
      sha256 "ad41bf9f5a1a5bd1c25d823b5b89b692ecb450d497074d8437e4eb29baf760ad"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
