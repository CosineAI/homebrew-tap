# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1607"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1607/cos-darwin-arm64.zip"
      sha256 "00f89dc977f04f53ccd489cf05a539bbc0ee00b75e3f6bfc9f20bd28569a53cf"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1607/cos-linux-amd64-glibc2.35.zip"
      sha256 "ece9832f63b8167a2a76b2aad35798a8c0b8be6b87df5ad77930a76126089693"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1607/cos-linux-arm64.zip"
      sha256 "280a4cfdb8e5ae34537b7dc81393d7774a5c714189c11c89006fc1c25515fd49"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
