# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1545"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1545/cos-darwin-arm64.zip"
      sha256 "2dceae4a7ff75ecf12a8c4c0f75f1faa1f77b86bbd5caa29bb65581cb07ed4ee"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1545/cos-linux-amd64-glibc2.35.zip"
      sha256 "8c2db6f8adc6d30aad390a27f191a4b9d752db0492591ebb3ba436f0ef1af200"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1545/cos-linux-arm64.zip"
      sha256 "78026d164cfddd0f1c5197506c3dd04df1bab6e7c4b20c8eff2437b26aa870e5"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
