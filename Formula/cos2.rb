# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1618"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1618/cos-darwin-arm64.zip"
      sha256 "e6634bb35e1accb85073286958498636c5b6236af177f4c425fc6ec392af05b7"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1618/cos-linux-amd64-glibc2.35.zip"
      sha256 "32bcbc1cf673bf6c66dfbcf54c086352bf0e5660910d94344b48798599b7b9c7"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1618/cos-linux-arm64.zip"
      sha256 "489112b81d40534b01e0e68e3818f732819f3edf715fdfcc3fecb3480456a6a7"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
