# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1602"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1602/cos-darwin-arm64.zip"
      sha256 "69bcc088386282381e068d459e65dc9b6a8039df4dc2ae3fa5554379ab4f0de3"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1602/cos-linux-amd64-glibc2.35.zip"
      sha256 "56c4372377a2c2ca7a1e221ea4bb5417ec715a63bd1bff471bcfb14f03881dca"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1602/cos-linux-arm64.zip"
      sha256 "aa90f0011c9538cd2ce8af0675a1cab591120920f46ff43f69841b6552ea67c3"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
