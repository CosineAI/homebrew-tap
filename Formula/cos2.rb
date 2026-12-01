# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1548"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1548/cos-darwin-arm64.zip"
      sha256 "ba266f9c7424c1c2e3271c3391627843aacda15a88ce0f7750093a3b554be595"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1548/cos-linux-amd64-glibc2.35.zip"
      sha256 "51ff0239363b65fb179492cf870caf070f8ab781ebff2942f111b319b9e4bb50"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1548/cos-linux-arm64.zip"
      sha256 "338cb488dacf2d5ef7c625542a150f16cb9baa5cb2187a80765c574f47d1b768"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
