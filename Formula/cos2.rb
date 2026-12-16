# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1626"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1626/cos-darwin-arm64.zip"
      sha256 "194be5ccdfe6fa792094b47fceed325a7aa7a6098fc821321ef66d47e6a67a09"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1626/cos-linux-amd64-glibc2.35.zip"
      sha256 "2ea8b9387a4d955d6410aa4557a61d6024beb386f791464d22338917078e17c8"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1626/cos-linux-arm64.zip"
      sha256 "4ad48c23cc447a75c648a3c5f959726e4e4c1f49dbfa66850be06aa03d97fd71"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
