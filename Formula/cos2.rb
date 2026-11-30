# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1535"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1535/cos-darwin-arm64.zip"
      sha256 "da1d0bd502e8a213e73650e9604596d13d5a7b0d35f5557ba959f944e1bb65ea"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1535/cos-linux-amd64-glibc2.35.zip"
      sha256 "a507d5516f16862f1b10a352961bc5579db2d43c705815fc45669bd34233e592"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1535/cos-linux-arm64.zip"
      sha256 "0a7eafece01905f7113e477c64b00a1f358c5fd4249e13a6dd4c5e2a6300d231"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
