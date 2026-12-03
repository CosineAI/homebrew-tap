# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1560"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1560/cos-darwin-arm64.zip"
      sha256 "7ecb1f0d98f5db92c4f2ee2ea66cf2590b2c1b61a4894d22fe89bdd82ad9cc81"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1560/cos-linux-amd64-glibc2.35.zip"
      sha256 "be79d1d6e1f39c114d7f7c7e40ffbc82a23fb378aa8f021fbd683cb010270942"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1560/cos-linux-arm64.zip"
      sha256 "33e6f44891b8a81dd08fa783437ed26b67b34f731cb9dbf76a13741398c08cbc"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
