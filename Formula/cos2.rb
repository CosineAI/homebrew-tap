# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1599"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1599/cos-darwin-arm64.zip"
      sha256 "2809c0b2a0d049a56a8eaec14bc27034c4752b986cee3d9c0f840a630650cf2e"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1599/cos-linux-amd64-glibc2.35.zip"
      sha256 "258806cbbca0df3b39b10f7f6ae500cc441dfd920eed3dacd2c6594107470a47"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1599/cos-linux-arm64.zip"
      sha256 "8100bbb6d1faf35f91d2ed61d7987f54c006da8cf2c33941f354e99765770a7f"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
