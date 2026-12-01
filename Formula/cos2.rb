# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1544"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1544/cos-darwin-arm64.zip"
      sha256 "961883494c7c1ea6f985f09d98a0fea5c67173be523d0f794192b1989c8a5302"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1544/cos-linux-amd64-glibc2.35.zip"
      sha256 "858ee6e8f1c2d66b75fcb10b10f3e54b12f7f2beecca1e418170c44580d52cd3"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1544/cos-linux-arm64.zip"
      sha256 "f7a2ac8e4a91d96985576654c921178c9e56041b2e2b2a409f8cdf44efa52c54"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
