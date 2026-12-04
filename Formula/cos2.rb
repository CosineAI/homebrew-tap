# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1582"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1582/cos-darwin-arm64.zip"
      sha256 "e285525b5bd0da399d06981ca5a291713fb1ff339c6099024244477c302b325a"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1582/cos-linux-amd64-glibc2.35.zip"
      sha256 "6b7f7b292c9a089fd842faa6a404a7ad0e68778e807a66656e36909f63ad86c2"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1582/cos-linux-arm64.zip"
      sha256 "5cebffa905cbc1147978c40a4fed4177839e02353500d9ecc4a0e1713c832c58"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
