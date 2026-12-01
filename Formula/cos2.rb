# typed: false
# frozen_string_literal: true

class Cos2 < Formula
  desc "Nightly builds of the Cosine CLI"
  homepage "https://cosine.sh/cli"
  version "nightly-1543"

  on_macos do
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1543/cos-darwin-arm64.zip"
      sha256 "5fe5fbf69b6e55db62fe8bd825d5e8b83a6982876e097ce7ad3084d5e115c9d2"
      def install
        bin.install "cos" => "cos2"
        (prefix/"Resources").install "Cosine Computer Use Staging.app"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://software.cosine.sh/cli/nightly/nightly-1543/cos-linux-amd64-glibc2.35.zip"
      sha256 "977cafb5864cc26ffdd36107b4c9d2e7fce0e81c24b704a649068c2b9f60a020"
      def install
        bin.install "cos" => "cos2"
      end
    end
    if Hardware::CPU.arm?
      url "https://software.cosine.sh/cli/nightly/nightly-1543/cos-linux-arm64.zip"
      sha256 "6343ba7ab70d7f4c1cbc30d6b6913de518975136b5b7e3bd5e1f60d1f5c033b2"
      def install
        bin.install "cos" => "cos2"
      end
    end
  end
end
